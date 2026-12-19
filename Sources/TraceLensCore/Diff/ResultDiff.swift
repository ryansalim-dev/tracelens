import Foundation

/// A stored Result paired with its analyzed trace, as passed into `ResultDiff.compare`.
public struct StoredResult: Sendable, Hashable {
    public var record: TraceResultRecord
    public var trace: AnalyzedTrace

    public init(record: TraceResultRecord, trace: AnalyzedTrace) {
        self.record = record
        self.trace = trace
    }
}

/// A comparison of two Results: how the Verdict moved, which Findings were fixed, are new,
/// improved, regressed or unchanged (comparing impacted time per occurrence with a ±25% band),
/// and any warnings about whether the comparison is fair.
public struct ResultDiff: Sendable, Codable, Hashable {
    /// How a Verdict moved between the earlier and later Result.
    public enum Direction: String, Sendable, Codable, Hashable {
        case improved
        case regressed
        case unchanged
    }

    public struct VerdictChange: Sendable, Codable, Hashable {
        public var before: HealthLevel
        public var after: HealthLevel
        public var direction: Direction

        public init(before: HealthLevel, after: HealthLevel, direction: Direction) {
            self.before = before
            self.after = after
            self.direction = direction
        }
    }

    public enum FindingStatus: String, Sendable, Codable, Hashable {
        case fixed
        case new
        case improved
        case regressed
        case unchanged

        /// Sort priority so the most actionable changes appear first.
        var sortOrder: Int {
            switch self {
            case .regressed: 0
            case .new: 1
            case .improved: 2
            case .fixed: 3
            case .unchanged: 4
            }
        }
    }

    public struct FindingChange: Sendable, Codable, Hashable {
        public var status: FindingStatus
        public var ruleID: String
        public var title: String
        public var pillar: AnalysisPillar
        /// Normalized symbol of the triggering App Frame, or nil when the Finding had none.
        public var triggerSymbol: String?
        public var beforeFindingID: String?
        public var afterFindingID: String?
        /// 1-indexed rank in the earlier Result's Findings.
        public var beforeRank: Int?
        /// 1-indexed rank in the later Result's Findings.
        public var afterRank: Int?
        public var beforePerOccurrenceMs: Double?
        public var afterPerOccurrenceMs: Double?
        public var beforeOccurrences: Int?
        public var afterOccurrences: Int?
        /// `(after - before) / before` for matched Findings when `before > 0`.
        public var relativeChange: Double?

        public init(
            status: FindingStatus, ruleID: String, title: String, pillar: AnalysisPillar,
            triggerSymbol: String?, beforeFindingID: String?, afterFindingID: String?,
            beforeRank: Int?, afterRank: Int?, beforePerOccurrenceMs: Double?,
            afterPerOccurrenceMs: Double?, beforeOccurrences: Int?, afterOccurrences: Int?,
            relativeChange: Double?
        ) {
            self.status = status
            self.ruleID = ruleID
            self.title = title
            self.pillar = pillar
            self.triggerSymbol = triggerSymbol
            self.beforeFindingID = beforeFindingID
            self.afterFindingID = afterFindingID
            self.beforeRank = beforeRank
            self.afterRank = afterRank
            self.beforePerOccurrenceMs = beforePerOccurrenceMs
            self.afterPerOccurrenceMs = afterPerOccurrenceMs
            self.beforeOccurrences = beforeOccurrences
            self.afterOccurrences = afterOccurrences
            self.relativeChange = relativeChange
        }
    }

    public struct Warning: Sendable, Codable, Hashable {
        public enum Kind: String, Sendable, Codable, Hashable {
            case targetMismatch
            case flowMismatch
            case presetMismatch
            case configurationMismatch
            case sameBinary
        }

        public var kind: Kind
        public var message: String

        public init(kind: Kind, message: String) {
            self.kind = kind
            self.message = message
        }
    }

    /// Default ±25% tolerance band on impacted time per occurrence (ADR 0001).
    public static let defaultTolerance: Double = 0.25

    public var beforeID: String
    public var afterID: String
    public var verdict: VerdictChange
    public var findings: [FindingChange]
    public var warnings: [Warning]
    public var tolerance: Double

    public init(
        beforeID: String, afterID: String, verdict: VerdictChange,
        findings: [FindingChange], warnings: [Warning], tolerance: Double = defaultTolerance
    ) {
        self.beforeID = beforeID
        self.afterID = afterID
        self.verdict = verdict
        self.findings = findings
        self.warnings = warnings
        self.tolerance = tolerance
    }

    /// Compares `before` (earlier) to `after` (later).
    public static func compare(
        before: StoredResult, after: StoredResult, tolerance: Double = defaultTolerance
    ) -> ResultDiff {
        let verdict = verdictChange(before: before.trace.verdict.level, after: after.trace.verdict.level)
        let findings = compareFindings(before: before.trace.findings, after: after.trace.findings, tolerance: tolerance)
        let warnings = comparisonWarnings(before: before.record, after: after.record)
        return ResultDiff(beforeID: before.record.resultID, afterID: after.record.resultID,
                          verdict: verdict, findings: findings, warnings: warnings, tolerance: tolerance)
    }

    /// Selects the most recent earlier Result of the same Flow and Target as `result`.
    /// Returns nil when `result` has no Flow or Target, or when no earlier matching Result exists.
    public static func previousResult(
        for result: TraceResultRecord, in candidates: [TraceResultRecord]
    ) -> TraceResultRecord? {
        guard let flow = result.flowLabel, let buildID = result.buildID else { return nil }
        return candidates
            .filter { candidate in
                candidate.resultID != result.resultID
                    && candidate.flowLabel == flow
                    && candidate.buildID == buildID
                    && isEarlier(candidate, than: result)
            }
            .max { lhs, rhs in isEarlier(lhs, than: rhs) }
    }

    // MARK: - Helpers

    private struct MatchKey: Hashable {
        var ruleID: String
        var triggerSymbol: String?
    }

    private struct IndexedFinding {
        var rank: Int
        var finding: RankedFinding
        var triggerSymbol: String?
    }

    private static func isEarlier(_ lhs: TraceResultRecord, than rhs: TraceResultRecord) -> Bool {
        if lhs.createdAt != rhs.createdAt { return lhs.createdAt < rhs.createdAt }
        return lhs.resultID < rhs.resultID
    }

    private static func verdictChange(before: HealthLevel, after: HealthLevel) -> VerdictChange {
        let direction: Direction = if after < before {
            .improved
        } else if after > before {
            .regressed
        } else {
            .unchanged
        }
        return VerdictChange(before: before, after: after, direction: direction)
    }

    private static func normalizedTriggerSymbol(of finding: RankedFinding) -> String? {
        guard let symbol = finding.triggerAppFrame?.symbolName else { return nil }
        let key = SymbolNormalizer.key(for: symbol)
        return key.isEmpty ? nil : key
    }

    private static func perOccurrenceMs(of finding: RankedFinding) -> Double {
        finding.impactedTimeMs / Double(max(1, finding.occurrenceCount))
    }

    private static func group(_ findings: [RankedFinding]) -> (groups: [MatchKey: [IndexedFinding]], order: [MatchKey]) {
        var groups: [MatchKey: [IndexedFinding]] = [:]
        var order: [MatchKey] = []
        for (index, finding) in findings.enumerated() {
            let symbol = normalizedTriggerSymbol(of: finding)
            let key = MatchKey(ruleID: finding.ruleID, triggerSymbol: symbol)
            if groups[key] == nil { order.append(key) }
            groups[key, default: []].append(IndexedFinding(rank: index + 1, finding: finding, triggerSymbol: symbol))
        }
        return (groups, order)
    }

    private static func compareFindings(
        before: [RankedFinding], after: [RankedFinding], tolerance: Double
    ) -> [FindingChange] {
        let beforeGrouped = group(before)
        let afterGrouped = group(after)
        var keyOrder = beforeGrouped.order
        for key in afterGrouped.order where beforeGrouped.groups[key] == nil {
            keyOrder.append(key)
        }

        var changes: [FindingChange] = []
        for key in keyOrder {
            let lhs = beforeGrouped.groups[key] ?? []
            let rhs = afterGrouped.groups[key] ?? []
            let count = max(lhs.count, rhs.count)
            for i in 0..<count {
                switch (i < lhs.count ? lhs[i] : nil, i < rhs.count ? rhs[i] : nil) {
                case let (b?, a?):
                    changes.append(matchedChange(before: b, after: a, tolerance: tolerance))
                case let (b?, nil):
                    changes.append(FindingChange(
                        status: .fixed, ruleID: b.finding.ruleID, title: b.finding.title, pillar: b.finding.pillar,
                        triggerSymbol: b.triggerSymbol, beforeFindingID: b.finding.id, afterFindingID: nil,
                        beforeRank: b.rank, afterRank: nil,
                        beforePerOccurrenceMs: perOccurrenceMs(of: b.finding), afterPerOccurrenceMs: nil,
                        beforeOccurrences: b.finding.occurrenceCount, afterOccurrences: nil, relativeChange: nil))
                case let (nil, a?):
                    changes.append(FindingChange(
                        status: .new, ruleID: a.finding.ruleID, title: a.finding.title, pillar: a.finding.pillar,
                        triggerSymbol: a.triggerSymbol, beforeFindingID: nil, afterFindingID: a.finding.id,
                        beforeRank: nil, afterRank: a.rank,
                        beforePerOccurrenceMs: nil, afterPerOccurrenceMs: perOccurrenceMs(of: a.finding),
                        beforeOccurrences: nil, afterOccurrences: a.finding.occurrenceCount, relativeChange: nil))
                case (nil, nil):
                    break
                }
            }
        }

        return changes.sorted { lhs, rhs in
            if lhs.status.sortOrder != rhs.status.sortOrder { return lhs.status.sortOrder < rhs.status.sortOrder }
            let lhsImpact = lhs.afterPerOccurrenceMs ?? lhs.beforePerOccurrenceMs ?? 0
            let rhsImpact = rhs.afterPerOccurrenceMs ?? rhs.beforePerOccurrenceMs ?? 0
            if lhsImpact != rhsImpact { return lhsImpact > rhsImpact }
            return (lhs.afterRank ?? lhs.beforeRank ?? Int.max) < (rhs.afterRank ?? rhs.beforeRank ?? Int.max)
        }
    }

    private static func matchedChange(
        before: IndexedFinding, after: IndexedFinding, tolerance: Double
    ) -> FindingChange {
        let beforeMs = perOccurrenceMs(of: before.finding)
        let afterMs = perOccurrenceMs(of: after.finding)
        let status: FindingStatus
        let relative: Double?
        if beforeMs == 0 {
            status = afterMs > 0 ? .regressed : .unchanged
            relative = afterMs == 0 ? 0 : nil
        } else {
            let delta = (afterMs - beforeMs) / beforeMs
            relative = delta
            if delta < -tolerance {
                status = .improved
            } else if delta > tolerance {
                status = .regressed
            } else {
                status = .unchanged
            }
        }
        return FindingChange(
            status: status, ruleID: after.finding.ruleID, title: after.finding.title, pillar: after.finding.pillar,
            triggerSymbol: after.triggerSymbol, beforeFindingID: before.finding.id, afterFindingID: after.finding.id,
            beforeRank: before.rank, afterRank: after.rank,
            beforePerOccurrenceMs: beforeMs, afterPerOccurrenceMs: afterMs,
            beforeOccurrences: before.finding.occurrenceCount, afterOccurrences: after.finding.occurrenceCount,
            relativeChange: relative)
    }

    private static func comparisonWarnings(before: TraceResultRecord, after: TraceResultRecord) -> [Warning] {
        var warnings: [Warning] = []
        if before.buildID != after.buildID {
            warnings.append(Warning(
                kind: .targetMismatch,
                message: "Different Targets: `\(before.buildID ?? "none")` vs `\(after.buildID ?? "none")`."))
        }
        if before.flowLabel != after.flowLabel {
            warnings.append(Warning(
                kind: .flowMismatch,
                message: "Different Flows: `\(before.flowLabel ?? "none")` vs `\(after.flowLabel ?? "none")`."))
        }
        if before.preset != after.preset {
            warnings.append(Warning(
                kind: .presetMismatch,
                message: "Different Presets: \(before.preset?.displayName ?? "none") vs \(after.preset?.displayName ?? "none")."))
        }
        if before.buildConfiguration != after.buildConfiguration {
            warnings.append(Warning(
                kind: .configurationMismatch,
                message: "Different build configurations: \(before.buildConfiguration ?? "none") vs \(after.buildConfiguration ?? "none")."))
        }
        if let a = before.binaryID, let b = after.binaryID, !a.isEmpty, a == b {
            warnings.append(Warning(
                kind: .sameBinary,
                message: "Both Results come from the same binary (`\(a)`): rebuild in Xcode before re-recording so the Diff reflects your fix."))
        }
        return warnings
    }
}
