import ArgumentParser
import Foundation
import TraceLensCore

struct AnalyzeCommand: CLICommand {
    static let configuration = CommandConfiguration(
        commandName: "analyze",
        abstract: "Analyze a .trace file and store its Result.",
        discussion: "Prints the new Result's id. Re-analyzing an unchanged trace returns the stored Result.")

    @Argument(help: "Path to the .trace bundle.")
    var trace: String

    @Option(help: "A label for the Result. Defaults to the trace's run name.")
    var label: String?

    @OptionGroup var output: OutputOptions

    func execute(_ context: CommandContext) async throws -> String {
        let url = context.resolve(path: trace)
        guard FileManager.default.fileExists(atPath: url.path) else {
            throw CLIError(code: .usage, message: "No trace at \(url.path).")
        }
        let store = try context.openStore()
        let settings = TraceLensSettings.load(from: context.dependencies.paths)
        let orchestrator = TraceAnalysisOrchestrator(extractor: context.dependencies.extractor, store: store, settings: settings.analysis)
        let record: TraceResultRecord
        do {
            let result = try await orchestrator.analyzeAndStore(AnalysisRequest(traceURL: url, label: label, source: .imported))
            guard let stored = result.record else { throw CLIError(code: .analysisFailed, message: "The Result was not stored.") }
            record = stored
        } catch let error as CLIError {
            throw error
        } catch {
            throw CLIError(code: .analysisFailed, message: "Analysis of \(url.lastPathComponent) failed: \(TraceLensCLI.oneLine(error.localizedDescription))")
        }

        if output.json {
            return try JSONOutput.encode(ResultSummaryJSON(record))
        }
        return """
            Analyzed `\(url.lastPathComponent)` → Result **\(record.resultID)**

            Verdict: **\(record.healthLevel.displayName)**. \(record.verdictSummary)
            Findings: \(record.findingCount)

            Next: `tracelens show \(record.resultID)`
            """
    }
}
