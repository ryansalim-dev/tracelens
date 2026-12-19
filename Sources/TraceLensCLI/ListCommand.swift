import ArgumentParser
import Foundation
import TraceLensCore

struct ListCommand: CLICommand {
    static let configuration = CommandConfiguration(
        commandName: "list",
        abstract: "List recent Results, newest first.")

    @Option(help: "How many Results to show.")
    var limit = 10

    @OptionGroup var output: OutputOptions

    func validate() throws {
        guard limit > 0 else { throw ValidationError("--limit must be at least 1.") }
    }

    func execute(_ context: CommandContext) async throws -> String {
        let records = try await context.openStore().list(limit: limit)
        if output.json {
            return try JSONOutput.encode(["results": records.map(ResultSummaryJSON.init)])
        }
        guard !records.isEmpty else {
            return """
                No Results yet.

                Next: `tracelens analyze <file.trace>`
                """
        }
        var lines = [
            "| Id | Label | Flow | Target | Preset | Configuration | Binary | Process | Verdict | Findings | Analyzed |",
            "|---|---|---|---|---|---|---|---|---|---|---|",
        ]
        for record in records {
            let cells = [record.resultID, record.label, record.flowLabel ?? "–", record.buildID ?? "–",
                         record.preset?.displayName ?? "–", record.buildConfiguration ?? "–", record.binaryID ?? "–", record.processName ?? "–", record.healthLevel.displayName,
                         "\(record.findingCount)", Markdown.date(record.createdAt)]
            lines.append("| " + cells.map(Markdown.cell).joined(separator: " | ") + " |")
        }
        lines += ["", "Next: `tracelens show --latest`"]
        return lines.joined(separator: "\n")
    }
}
