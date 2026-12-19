import ArgumentParser
import Foundation
import TraceLensCore

struct PromptCommand: CLICommand {
    static let configuration = CommandConfiguration(
        commandName: "prompt",
        abstract: "Print the Agent Prompt for one Finding of a Result.",
        discussion: """
            Prints the same Agent Prompt as the app's "Copy Agent Prompt", with source snippets \
            from the Source Root (see --repo) and paths sanitized as set in settings.

            A --finding that doesn't exist in the Result is a usage error (exit code 2).
            """)

    @Argument(help: "The Result id, as printed by `analyze` or `list`.")
    var id: String

    @Option(help: ArgumentHelp("The Finding: its rank as `show` numbers it (1 is the top Finding), or its id.", valueName: "N"))
    var finding: String

    @OptionGroup var sourceRoot: SourceRootOptions

    @OptionGroup var output: OutputOptions

    func execute(_ context: CommandContext) async throws -> String {
        let (record, trace) = try await context.loadResult(id)
        let (rank, selected) = try FindingSelector.find(finding, in: trace, resultID: record.resultID)
        let settings = try context.settingsWithSourceRoot(for: trace, options: sourceRoot)
        let prompt = settings.exportEngine(for: trace).prompt(for: selected, in: trace)

        if output.json {
            return try JSONOutput.encode(PromptJSON(resultID: record.resultID, findingID: selected.id, rank: rank,
                                                    ruleID: selected.ruleID, prompt: prompt))
        }
        return prompt
    }
}

/// `prompt --json`.
struct PromptJSON: Encodable {
    var resultID: String
    var findingID: String
    var rank: Int
    var ruleID: String
    var prompt: String
}
