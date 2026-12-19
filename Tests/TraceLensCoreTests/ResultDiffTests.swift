import Foundation
import Testing
@testable import TraceLensCore

@Suite("Result Diff")
struct ResultDiffTests {
    /// Analyzes the HitchyCart fixture once and wraps it with configurable Recording metadata.
    private static func fixtureTrace() async throws -> AnalyzedTrace {
        let orchestrator = TraceAnalysisOrchestrator(extractor: FixtureExtractor(), store: nil)
        return try await orchestrator.analyze(traceURL: FixtureExtractor.traceURL, label: "Checkout")
    }

    private static func makeResult(
        id: String, trace: AnalyzedTrace, createdAt: Date = Date(timeIntervalSince1970: 1_800_000_000),
        flow: String? = "checkout", buildID: String? = "sim-hitchycart-iphone17pro",
        preset: RecordingPreset? = .allPillars, configuration: String? = "Release", binaryID: String? = nil
    ) -> StoredResult {
        let metadata = RecordingMetadata(flowLabel: flow, buildID: buildID, preset: preset,
                                         buildConfiguration: configuration, binaryID: binaryID)
        let record = TraceResultRecord(
            resultID: id, label: trace.label, createdAt: createdAt, tracePath: trace.tracePath,
            source: buildID.map { .recorded(buildID: $0) } ?? .imported,
            scope: trace.scope, capabilities: trace.capabilities,
            symbolicationRatio: trace.metrics.appFrameSymbolicationRatio,
            healthLevel: trace.verdict.level, verdictSummary: trace.verdict.summary,
            hangCount: trace.metrics.hangCount, worstHangMs: trace.metrics.worstHangMs,
            findingCount: trace.findings.count, topFindingTitles: trace.findings.prefix(5).map(\.title),
            processName: "HitchyCart", durationSeconds: trace.metrics.durationSeconds, metadata: metadata)
        return StoredResult(record: record, trace: trace)
    }

    private static func editing(
        _ finding: RankedFinding, id: String? = nil, ruleID: String? = nil,
        impactedTimeMs: Double? = nil, occurrenceCount: Int? = nil, triggerSymbol: String? = nil
    ) -> RankedFinding {
        var trigger = finding.triggerAppFrame
        if let triggerSymbol {
            trigger = CallTreeNode(
                id: trigger?.id ?? "n1", symbolName: triggerSymbol, rawSymbolKey: triggerSymbol,
                moduleName: "HitchyCart", tier: .app, categories: [],
                totalTimeMs: impactedTimeMs ?? finding.impactedTimeMs, totalPercent: 10,
                selfTimeMs: 0, selfPercent: 0)
        }
        return RankedFinding(
            id: id ?? finding.id, ruleID: ruleID ?? finding.ruleID, pillar: finding.pillar,
            severity: finding.severity, impactScore: finding.impactScore, title: finding.title,
            impactSummary: finding.impactSummary,
            impactedTimeMs: impactedTimeMs ?? finding.impactedTimeMs,
            occurrenceCount: occurrenceCount ?? finding.occurrenceCount,
            explanation: finding.explanation, recommendation: finding.recommendation,
            triggerAppFrame: trigger, representativeStacks: finding.representativeStacks,
            sourceSearchTerms: finding.sourceSearchTerms, linkedIncidentIDs: finding.linkedIncidentIDs)
    }

    @Test func classifiesFixedNewImprovedRegressedAndUnchangedWithNormalizedSymbols() async throws {
        let base = try await Self.fixtureTrace()
        let template = try #require(base.findings.first)

        // Five distinct Findings on `before` and `after`:
        // 1. Fixed: present only in before
        let fixedBefore = Self.editing(template, id: "f-fixed", ruleID: "LOCK-MAIN-SEMAPHORE",
                                       impactedTimeMs: 500, occurrenceCount: 1, triggerSymbol: "CartStore.load()")
        // 2. Improved: 200ms/occ -> 100ms/occ (-50%, outside -25% band), symbol varies by specialization & closure index
        let improvedBefore = Self.editing(template, id: "f-imp-a", ruleID: "JSON-MAIN-THREAD",
                                          impactedTimeMs: 400, occurrenceCount: 2,
                                          triggerSymbol: "specialized closure #1 in FeedMapper.parse(_:)")
        let improvedAfter = Self.editing(template, id: "f-imp-b", ruleID: "JSON-MAIN-THREAD",
                                         impactedTimeMs: 300, occurrenceCount: 3,
                                         triggerSymbol: "closure #4 in FeedMapper.parse(_:)")
        // 3. Regressed: 100ms/occ -> 150ms/occ (+50%, outside +25% band)
        let regressedBefore = Self.editing(template, id: "f-reg-a", ruleID: "IO-MAIN-DISK",
                                           impactedTimeMs: 100, occurrenceCount: 1, triggerSymbol: "DiskCache.read()")
        let regressedAfter = Self.editing(template, id: "f-reg-b", ruleID: "IO-MAIN-DISK",
                                          impactedTimeMs: 300, occurrenceCount: 2, triggerSymbol: "DiskCache.read()")
        // 4. Unchanged: 100ms/occ -> 110ms/occ (+10%, inside ±25% band)
        let unchangedBefore = Self.editing(template, id: "f-unc-a", ruleID: "IMAGE-MAIN-DECODE",
                                           impactedTimeMs: 200, occurrenceCount: 2, triggerSymbol: "ThumbView.decode()")
        let unchangedAfter = Self.editing(template, id: "f-unc-b", ruleID: "IMAGE-MAIN-DECODE",
                                          impactedTimeMs: 110, occurrenceCount: 1, triggerSymbol: "ThumbView.decode()")
        // 5. New: present only in after
        let newAfter = Self.editing(template, id: "f-new", ruleID: "CORE-DATA-MAIN",
                                    impactedTimeMs: 180, occurrenceCount: 1, triggerSymbol: "OrderSync.save()")

        var beforeTrace = base
        beforeTrace.findings = [fixedBefore, improvedBefore, regressedBefore, unchangedBefore]
        beforeTrace.verdict = HealthVerdict(level: .critical, reasons: [])
        var afterTrace = base
        afterTrace.findings = [improvedAfter, regressedAfter, unchangedAfter, newAfter]
        afterTrace.verdict = HealthVerdict(level: .needsAttention, reasons: [])

        let diff = ResultDiff.compare(
            before: Self.makeResult(id: "res_1", trace: beforeTrace, binaryID: "UUID-A"),
            after: Self.makeResult(id: "res_2", trace: afterTrace, binaryID: "UUID-B"))

        #expect(diff.verdict == ResultDiff.VerdictChange(before: .critical, after: .needsAttention, direction: .improved))
        #expect(diff.warnings.isEmpty)

        let byRule = Dictionary(uniqueKeysWithValues: diff.findings.map { ($0.ruleID, $0) })
        #expect(byRule["LOCK-MAIN-SEMAPHORE"]?.status == .fixed)
        #expect(byRule["JSON-MAIN-THREAD"]?.status == .improved)
        #expect(byRule["IO-MAIN-DISK"]?.status == .regressed)
        #expect(byRule["IMAGE-MAIN-DECODE"]?.status == .unchanged)
        #expect(byRule["CORE-DATA-MAIN"]?.status == .new)
        #expect(byRule["JSON-MAIN-THREAD"]?.beforePerOccurrenceMs == 200)
        #expect(byRule["JSON-MAIN-THREAD"]?.afterPerOccurrenceMs == 100)
    }

    @Test func bandEdgesAtPlusAndMinusTwentyFivePercentPerOccurrence() async throws {
        let base = try await Self.fixtureTrace()
        let template = try #require(base.findings.first)

        // Each rule starts at 100ms per occurrence (200ms over 2 occurrences).
        func pair(_ rule: String, afterTotalMs: Double, afterOccurrences: Int) -> (RankedFinding, RankedFinding) {
            (
                Self.editing(template, id: "\(rule)-a", ruleID: rule, impactedTimeMs: 200, occurrenceCount: 2, triggerSymbol: "App.work()"),
                Self.editing(template, id: "\(rule)-b", ruleID: rule, impactedTimeMs: afterTotalMs, occurrenceCount: afterOccurrences, triggerSymbol: "App.work()")
            )
        }

        let cases: [(String, Double, Int, ResultDiff.FindingStatus)] = [
            ("EDGE-MINUS-25", 75, 1, .unchanged),       // -25.0% exact edge
            ("EDGE-MINUS-26", 74, 1, .improved),        // -26.0% outside band
            ("EDGE-PLUS-25", 250, 2, .unchanged),       // 125ms/occ -> +25.0% exact edge
            ("EDGE-PLUS-26", 252, 2, .regressed),       // 126ms/occ -> +26.0% outside band
            ("MORE-OCC-SAME-RATE", 500, 5, .unchanged), // 100ms/occ -> 0% even though total is 2.5x
        ]
        var beforeTrace = base
        var afterTrace = base
        beforeTrace.findings = cases.map { pair($0.0, afterTotalMs: $0.1, afterOccurrences: $0.2).0 }
        afterTrace.findings = cases.map { pair($0.0, afterTotalMs: $0.1, afterOccurrences: $0.2).1 }

        let diff = ResultDiff.compare(
            before: Self.makeResult(id: "res_1", trace: beforeTrace),
            after: Self.makeResult(id: "res_2", trace: afterTrace))

        let byRule = Dictionary(uniqueKeysWithValues: diff.findings.map { ($0.ruleID, $0.status) })
        for (rule, _, _, expected) in cases {
            #expect(byRule[rule] == expected, "\(rule)")
        }
    }

    @Test func sameRuleDifferentTriggerAppFrameDoesNotMatch() async throws {
        let base = try await Self.fixtureTrace()
        let template = try #require(base.findings.first)
        var beforeTrace = base
        var afterTrace = base
        beforeTrace.findings = [Self.editing(template, id: "a", ruleID: "JSON-MAIN-THREAD", triggerSymbol: "CartParser.decode()")]
        afterTrace.findings = [Self.editing(template, id: "b", ruleID: "JSON-MAIN-THREAD", triggerSymbol: "ProfileParser.decode()")]

        let diff = ResultDiff.compare(
            before: Self.makeResult(id: "res_1", trace: beforeTrace),
            after: Self.makeResult(id: "res_2", trace: afterTrace))

        #expect(diff.findings.count == 2)
        #expect(Set(diff.findings.map(\.status)) == [.fixed, .new])
    }

    @Test func verdictMovementCoversImprovedRegressedAndUnchanged() async throws {
        let base = try await Self.fixtureTrace()
        func verdictDiff(_ from: HealthLevel, _ to: HealthLevel) -> ResultDiff.VerdictChange {
            var a = base; a.verdict = HealthVerdict(level: from, reasons: [])
            var b = base; b.verdict = HealthVerdict(level: to, reasons: [])
            return ResultDiff.compare(before: Self.makeResult(id: "a", trace: a), after: Self.makeResult(id: "b", trace: b)).verdict
        }

        #expect(verdictDiff(.critical, .healthy).direction == .improved)
        #expect(verdictDiff(.healthy, .needsAttention).direction == .regressed)
        #expect(verdictDiff(.needsAttention, .needsAttention).direction == .unchanged)
    }

    @Test func emitsEachMismatchWarningAndSameBinaryWarningOnlyWhenExpected() async throws {
        let base = try await Self.fixtureTrace()
        let baseline = Self.makeResult(id: "res_1", trace: base, flow: "checkout", buildID: "sim-a",
                                       preset: .allPillars, configuration: "Release", binaryID: "UUID-1")

        let clean = ResultDiff.compare(
            before: baseline,
            after: Self.makeResult(id: "res_2", trace: base, flow: "checkout", buildID: "sim-a",
                                   preset: .allPillars, configuration: "Release", binaryID: "UUID-2"))
        #expect(clean.warnings.isEmpty)

        // Nil binaries (e.g. attached or imported) never emit sameBinary.
        let nilBinaries = ResultDiff.compare(
            before: Self.makeResult(id: "res_1", trace: base, binaryID: nil),
            after: Self.makeResult(id: "res_2", trace: base, binaryID: nil))
        #expect(nilBinaries.warnings.isEmpty)

        // Each mismatch warning and the same-binary warning appear individually when expected.
        let targetDiff = ResultDiff.compare(
            before: baseline,
            after: Self.makeResult(id: "res_2", trace: base, flow: "checkout", buildID: "sim-b",
                                   preset: .allPillars, configuration: "Release", binaryID: "UUID-2"))
        #expect(targetDiff.warnings.map(\.kind) == [.targetMismatch])

        let flowDiff = ResultDiff.compare(
            before: baseline,
            after: Self.makeResult(id: "res_2", trace: base, flow: "browse", buildID: "sim-a",
                                   preset: .allPillars, configuration: "Release", binaryID: "UUID-2"))
        #expect(flowDiff.warnings.map(\.kind) == [.flowMismatch])

        let oneSidedFlowDiff = ResultDiff.compare(
            before: baseline,
            after: Self.makeResult(id: "res_2", trace: base, flow: nil, buildID: "sim-a",
                                   preset: .allPillars, configuration: "Release", binaryID: "UUID-2"))
        #expect(oneSidedFlowDiff.warnings.map(\.kind) == [.flowMismatch])

        let presetDiff = ResultDiff.compare(
            before: baseline,
            after: Self.makeResult(id: "res_2", trace: base, flow: "checkout", buildID: "sim-a",
                                   preset: .cpuAndHangs, configuration: "Release", binaryID: "UUID-2"))
        #expect(presetDiff.warnings.map(\.kind) == [.presetMismatch])

        let configDiff = ResultDiff.compare(
            before: baseline,
            after: Self.makeResult(id: "res_2", trace: base, flow: "checkout", buildID: "sim-a",
                                   preset: .allPillars, configuration: "Debug", binaryID: "UUID-2"))
        #expect(configDiff.warnings.map(\.kind) == [.configurationMismatch])

        let sameBinaryDiff = ResultDiff.compare(
            before: baseline,
            after: Self.makeResult(id: "res_2", trace: base, flow: "checkout", buildID: "sim-a",
                                   preset: .allPillars, configuration: "Release", binaryID: "UUID-1"))
        #expect(sameBinaryDiff.warnings.map(\.kind) == [.sameBinary])
    }

    @Test func previousResultSelectsMostRecentEarlierMatchingFlowAndTarget() async throws {
        let base = try await Self.fixtureTrace()
        let t0 = Date(timeIntervalSince1970: 1_800_000_000)
        let oldest = Self.makeResult(id: "res_1", trace: base, createdAt: t0, flow: "checkout", buildID: "sim-a").record
        let prev = Self.makeResult(id: "res_2", trace: base, createdAt: t0 + 10, flow: "checkout", buildID: "sim-a").record
        let otherFlow = Self.makeResult(id: "res_3", trace: base, createdAt: t0 + 15, flow: "browse", buildID: "sim-a").record
        let otherTarget = Self.makeResult(id: "res_4", trace: base, createdAt: t0 + 16, flow: "checkout", buildID: "sim-b").record
        let current = Self.makeResult(id: "res_5", trace: base, createdAt: t0 + 20, flow: "checkout", buildID: "sim-a").record
        let newer = Self.makeResult(id: "res_6", trace: base, createdAt: t0 + 30, flow: "checkout", buildID: "sim-a").record
        let all = [newer, current, otherTarget, otherFlow, prev, oldest]

        #expect(ResultDiff.previousResult(for: current, in: all)?.resultID == "res_2")
        #expect(ResultDiff.previousResult(for: oldest, in: all) == nil)

        // Imported / unnamed Results with no Flow or Target have no previous match.
        let imported = Self.makeResult(id: "res_7", trace: base, createdAt: t0 + 40, flow: nil, buildID: nil).record
        #expect(ResultDiff.previousResult(for: imported, in: all) == nil)
    }
}
