import ArgumentParser
import Foundation
import TraceLensCore

struct ShowCommand: CLICommand {
    static let configuration = CommandConfiguration(
        commandName: "show",
        abstract: "Show a Result's Verdict and ranked Findings.")

    @Argument(help: "The Result id, as printed by `analyze` or `list`.")
    var id: String?

    @Flag(help: "Show the most recent Result.")
    var latest = false

    @OptionGroup var output: OutputOptions

    func validate() throws {
        switch (id, latest) {
        case (nil, false): throw ValidationError("Pass a Result id or --latest.")
        case (.some, true): throw ValidationError("Pass either a Result id or --latest, not both.")
        default: break
        }
    }

    func execute(_ context: CommandContext) async throws -> String {
        let store = try context.openStore()
        let record: TraceResultRecord
        if let id {
            guard let found = try await store.record(id) else {
                throw CLIError(code: .resultNotFound, message: "No Result with id \(id). Run `tracelens list` to see stored Results.")
            }
            record = found
        } else {
            guard let newest = try await store.list(limit: 1).first else {
                throw CLIError(code: .resultNotFound, message: "No Results yet. Run `tracelens analyze <file.trace>` first.")
            }
            record = newest
        }
        guard let trace = try await store.digest(record.resultID) else {
            throw CLIError(code: .resultNotFound, message: "The data for Result \(record.resultID) is missing. Re-run `tracelens analyze \(record.tracePath)`.")
        }

        if output.json {
            return try JSONOutput.encode(ResultDetailJSON(record: record, trace: trace))
        }
        return markdown(record: record, trace: trace)
    }

    private func markdown(record: TraceResultRecord, trace: AnalyzedTrace) -> String {
        let metrics = trace.metrics
        var facts = ["Duration \(Formatting.number(metrics.durationSeconds) + " s")"]
        if let process = record.processName { facts.insert("Process \(process)", at: 0) }
        if metrics.hangCount > 0 {
            facts.append("\(metrics.hangCount) hang\(metrics.hangCount == 1 ? "" : "s") (worst \(Formatting.ms(metrics.worstHangMs)))")
        }
        var lines = [
            "# \(trace.label) (\(record.resultID))",
            "",
            "Verdict: **\(trace.verdict.level.displayName)**. \(trace.verdict.summary)",
            facts.joined(separator: " · "),
            "",
        ]
        if trace.findings.isEmpty {
            lines += ["No Findings.", "", "Next: `tracelens list`"]
            return lines.joined(separator: "\n")
        }
        lines.append("## Findings")
        lines.append("")
        for (index, finding) in trace.findings.enumerated() {
            lines.append("\(index + 1). `\(finding.id)` **\(finding.title)** [\(finding.ruleID), \(finding.severity.displayName)]. \(finding.impactSummary)")
        }
        lines += ["", "Next: `tracelens show \(record.resultID) --json` for impacts and search terms"]
        return lines.joined(separator: "\n")
    }
}
