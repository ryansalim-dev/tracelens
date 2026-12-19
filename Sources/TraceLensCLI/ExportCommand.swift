import ArgumentParser
import Foundation
import TraceLensCore

extension ExportOptions.Detail: ExpressibleByArgument {}

struct ExportCommand: CLICommand {
    static let configuration = CommandConfiguration(
        commandName: "export",
        abstract: "Print a Result's AI Export, or with --json its digest.",
        discussion: """
            Prints the same AI Export and digest JSON as the app's exports, with source snippets \
            from the Source Root (see --repo) and paths sanitized as set in settings.
            """)

    @Argument(help: "The Result id, as printed by `analyze` or `list`.")
    var id: String

    @Option(help: "The AI Export's token budget: compact, standard or detailed. Defaults to the setting.")
    var detail: ExportOptions.Detail?

    @OptionGroup var sourceRoot: SourceRootOptions

    @OptionGroup var output: OutputOptions

    func execute(_ context: CommandContext) async throws -> String {
        let (_, trace) = try await context.loadResult(id)
        let settings = try context.settingsWithSourceRoot(for: trace, options: sourceRoot)
        var engine = settings.exportEngine(for: trace)
        if output.json {
            return String(decoding: try engine.digestJSON(for: trace), as: UTF8.self)
        }
        if let detail { engine.options.detail = detail }
        return engine.aiBundle(for: trace)
    }
}
