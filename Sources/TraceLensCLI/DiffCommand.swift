import ArgumentParser
import Foundation
import TraceLensCore

struct DiffCommand: CLICommand {
    static let configuration = CommandConfiguration(
        commandName: "diff",
        abstract: "Compare two Results to see which Findings were fixed, are new, improved, regressed or unchanged.",
        discussion: """
            Pass two Result ids (`tracelens diff <before> <after>`), or one with `--previous` to compare \
            against the most recent earlier Result of the same Flow and Target. Matched Findings compare \
            impacted time per occurrence with a ±25% tolerance band. Warns (and still runs) on Target, \
            Flow, Preset or build-configuration mismatches, or when both Results come from the same binary.

            When `--previous` finds no earlier Result for that Flow and Target (or the Result has no Flow \
            or Target), the command exits with code 3 (Result not found).
            """)

    @Flag(help: "Compare the given Result against the most recent earlier Result of the same Flow and Target.")
    var previous = false

    @Argument(help: "The earlier Result id (or the Result id to compare when using --previous).")
    var first: String

    @Argument(help: "The later Result id (omit when using --previous).")
    var second: String?

    @OptionGroup var output: OutputOptions

    func validate() throws {
        if previous {
            if second != nil {
                throw ValidationError("Pass one Result id with --previous (`tracelens diff --previous <id>`).")
            }
        } else if second == nil {
            throw ValidationError("Pass two Result ids (`tracelens diff <before> <after>`), or one with --previous.")
        }
    }

    func execute(_ context: CommandContext) async throws -> String {
        let before: StoredResult
        let after: StoredResult
        if previous {
            after = try await loadStored(first, context)
            guard let flow = after.record.flowLabel, let buildID = after.record.buildID else {
                let missing = switch (after.record.flowLabel, after.record.buildID) {
                case (nil, nil): "Flow or Target"
                case (nil, _): "Flow label"
                default: "Target"
                }
                throw CLIError(
                    code: .resultNotFound,
                    message: "Result \(after.record.resultID) has no \(missing), so --previous can't find an earlier Result. Pass two Result ids instead.")
            }
            let store = try context.openStore()
            let candidates = try await store.list(flowLabel: flow, buildID: buildID, limit: nil)
            guard let previousRecord = ResultDiff.previousResult(for: after.record, in: candidates) else {
                throw CLIError(
                    code: .resultNotFound,
                    message: "No earlier Result for Flow `\(flow)` on Target `\(buildID)` before \(after.record.resultID). Run `tracelens list`.")
            }
            before = try await loadStored(previousRecord.resultID, context)
        } else {
            before = try await loadStored(first, context)
            after = try await loadStored(second!, context)
        }

        let diff = ResultDiff.compare(before: before, after: after)
        if output.json {
            return try JSONOutput.encode(DiffJSON(diff))
        }
        return markdown(diff, before: before.record, after: after.record)
    }

    private func loadStored(_ id: String, _ context: CommandContext) async throws -> StoredResult {
        let loaded = try await context.loadResult(id)
        return StoredResult(record: loaded.record, trace: loaded.trace)
    }

    private func markdown(_ diff: ResultDiff, before: TraceResultRecord, after: TraceResultRecord) -> String {
        let verdictLine: String = if diff.verdict.before == diff.verdict.after {
            "Verdict: **\(diff.verdict.after.displayName)** (unchanged)"
        } else {
            "Verdict: **\(diff.verdict.before.displayName)** → **\(diff.verdict.after.displayName)** (\(diff.verdict.direction.rawValue))"
        }

        let band = "±\(Int((diff.tolerance * 100).rounded()))% per-occurrence band"
        var lines = [
            "# Diff: \(diff.beforeID) → \(diff.afterID)",
            "",
            verdictLine,
        ]
        if let flow = after.flowLabel, before.flowLabel == flow,
           let buildID = after.buildID, before.buildID == buildID {
            lines.append("Flow `\(flow)` on Target `\(buildID)` · \(band)")
        } else {
            lines.append("Comparison tolerance: \(band)")
        }
        if !diff.warnings.isEmpty {
            lines.append("")
            for warning in diff.warnings {
                lines.append("Warning: \(warning.message)")
            }
        }

        lines.append("")
        if diff.findings.isEmpty {
            lines += ["No Findings in either Result.", "", "Next: `tracelens show \(diff.afterID)`"]
            return lines.joined(separator: "\n")
        }

        lines += [
            "## Findings",
            "",
            "| Status | Rule | Finding | Impact / occurrence |",
            "|---|---|---|---|",
        ]
        for change in diff.findings {
            let impact = impactCell(change)
            let cells = [change.status.rawValue, change.ruleID, change.title, impact]
            lines.append("| " + cells.map(Markdown.cell).joined(separator: " | ") + " |")
        }

        lines.append("")
        if let nextAction = diff.findings.first(where: { $0.afterRank != nil }), let rank = nextAction.afterRank {
            lines.append("Next: `tracelens prompt \(diff.afterID) --finding \(rank)` (or `tracelens show \(diff.afterID)`)")
        } else {
            lines.append("Next: `tracelens show \(diff.afterID)`")
        }
        return lines.joined(separator: "\n")
    }

    private func impactCell(_ change: ResultDiff.FindingChange) -> String {
        switch change.status {
        case .fixed:
            let before = change.beforePerOccurrenceMs.map(Formatting.ms) ?? "–"
            return "\(before) → gone"
        case .new:
            let after = change.afterPerOccurrenceMs.map(Formatting.ms) ?? "–"
            return "new (\(after))"
        case .improved, .regressed, .unchanged:
            let before = change.beforePerOccurrenceMs.map(Formatting.ms) ?? "–"
            let after = change.afterPerOccurrenceMs.map(Formatting.ms) ?? "–"
            if let rel = change.relativeChange {
                let pct = Int((rel * 100).rounded())
                let sign = pct > 0 ? "+" : ""
                return "\(before) → \(after) (\(sign)\(pct)%)"
            }
            return "\(before) → \(after)"
        }
    }
}

/// `diff --json`. Field names are part of the CLI's contract.
struct DiffJSON: Encodable {
    struct Verdict: Encodable {
        var before: String
        var after: String
        var direction: String
    }

    struct Warning: Encodable {
        var kind: String
        var message: String
    }

    struct Finding: Encodable {
        var status: String
        var ruleID: String
        var title: String
        var pillar: String
        var triggerSymbol: String?
        var beforeFindingID: String?
        var afterFindingID: String?
        var beforeRank: Int?
        var afterRank: Int?
        var beforePerOccurrenceMs: Double?
        var afterPerOccurrenceMs: Double?
        var beforeOccurrences: Int?
        var afterOccurrences: Int?
        var relativeChange: Double?
    }

    var beforeID: String
    var afterID: String
    var tolerance: Double
    var verdict: Verdict
    var warnings: [Warning]
    var findings: [Finding]

    init(_ diff: ResultDiff) {
        beforeID = diff.beforeID
        afterID = diff.afterID
        tolerance = diff.tolerance
        verdict = Verdict(before: diff.verdict.before.displayName,
                          after: diff.verdict.after.displayName,
                          direction: diff.verdict.direction.rawValue)
        warnings = diff.warnings.map { Warning(kind: $0.kind.rawValue, message: $0.message) }
        findings = diff.findings.map {
            Finding(status: $0.status.rawValue, ruleID: $0.ruleID, title: $0.title, pillar: $0.pillar.displayName,
                    triggerSymbol: $0.triggerSymbol, beforeFindingID: $0.beforeFindingID, afterFindingID: $0.afterFindingID,
                    beforeRank: $0.beforeRank, afterRank: $0.afterRank,
                    beforePerOccurrenceMs: $0.beforePerOccurrenceMs, afterPerOccurrenceMs: $0.afterPerOccurrenceMs,
                    beforeOccurrences: $0.beforeOccurrences, afterOccurrences: $0.afterOccurrences,
                    relativeChange: $0.relativeChange)
        }
    }
}
