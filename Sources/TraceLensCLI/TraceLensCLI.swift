import ArgumentParser
import Foundation
import TraceLensCore

/// Everything a command touches outside the process, injected so commands run in-process in tests.
public struct CLIDependencies: Sendable {
    public var paths: StorePaths
    public var runner: any SubprocessRunning
    public var extractor: any TraceExtractor
    public var workingDirectory: URL
    public var environment: [String: String]
    /// Where `targets` looks for Xcode builds.
    public var derivedDataRoot: URL
    /// The detached xctrace process `record` starts and `stop` interrupts.
    public var recorder: any RecorderProcessControl
    public var now: @Sendable () -> Date
    /// How long `stop` waits for an analysis another process (the app) is running.
    public var resultWaitTimeout: Duration

    public init(paths: StorePaths, runner: any SubprocessRunning, extractor: any TraceExtractor,
                workingDirectory: URL, environment: [String: String],
                derivedDataRoot: URL = BuildDiscoveryService.defaultDerivedData,
                recorder: any RecorderProcessControl = LiveRecorderProcessControl(),
                now: @escaping @Sendable () -> Date = { Date() },
                resultWaitTimeout: Duration = .seconds(900)) {
        self.paths = paths
        self.runner = runner
        self.extractor = extractor
        self.workingDirectory = workingDirectory
        self.environment = environment
        self.derivedDataRoot = derivedDataRoot
        self.recorder = recorder
        self.now = now
        self.resultWaitTimeout = resultWaitTimeout
    }

    /// The real process: the shared store (`TRACELENS_HOME` overrides it), `xcrun xctrace`, the current directory.
    public static func live() -> CLIDependencies {
        let runner = ProcessSubprocessRunner()
        let environment = ProcessInfo.processInfo.environment
        return CLIDependencies(
            paths: .resolved(environment: environment), runner: runner, extractor: XCTrace27Extractor(runner: runner),
            workingDirectory: URL(fileURLWithPath: FileManager.default.currentDirectoryPath, isDirectory: true),
            environment: environment)
    }
}

/// What a command run produced.
public struct CLIOutput: Sendable {
    public var stdout: String
    public var stderr: String
    public var exitCode: Int32
}

/// Stable exit codes. Documented in `tracelens --help`; never renumber.
public enum CLIExitCode: Int32, Sendable, CaseIterable {
    case success = 0
    case failure = 1
    case usage = 2
    case resultNotFound = 3
    case analysisFailed = 4
    case recordingRunning = 5
    case noRecording = 6
    case targetUnavailable = 7
    case deviceNotAllowed = 8
    case recordingFailed = 9

    var meaning: String {
        switch self {
        case .success: "success"
        case .failure: "unexpected error"
        case .usage: "usage error (bad arguments, options or input path)"
        case .resultNotFound: "Result not found"
        case .analysisFailed: "analysis failed"
        case .recordingRunning: "a Recording is already running"
        case .noRecording: "no Recording is running"
        case .targetUnavailable: "Target not found or offline"
        case .deviceNotAllowed: "physical device refused without --allow-device"
        case .recordingFailed: "the Recording could not start or finish"
        }
    }
}

/// A failure a command reports as a one-line error and a stable exit code.
struct CLIError: Error {
    var code: CLIExitCode
    var message: String
}

public enum TraceLensCLI {
    /// Parses and runs one `tracelens` invocation (arguments exclude the executable name).
    public static func run(_ arguments: [String], dependencies: CLIDependencies) async -> CLIOutput {
        let command: ParsableCommand
        do {
            command = try RootCommand.parseAsRoot(arguments)
        } catch {
            let code = RootCommand.exitCode(for: error)
            let message = RootCommand.fullMessage(for: error)
            if code == .success { return CLIOutput(stdout: message + "\n", stderr: "", exitCode: 0) }
            return CLIOutput(stdout: "", stderr: message + "\n", exitCode: CLIExitCode.usage.rawValue)
        }
        guard let runnable = command as? CLICommand else {
            // `--help` and `help <command>` parse to ArgumentParser's internal help command.
            return CLIOutput(stdout: helpText(for: arguments) + "\n", stderr: "", exitCode: 0)
        }
        do {
            let output = try await runnable.execute(CommandContext(dependencies: dependencies))
            return CLIOutput(stdout: output.hasSuffix("\n") ? output : output + "\n", stderr: "", exitCode: 0)
        } catch let error as CLIError {
            return CLIOutput(stdout: "", stderr: "error: \(error.message)\n", exitCode: error.code.rawValue)
        } catch {
            return CLIOutput(stdout: "", stderr: "error: \(oneLine(error.localizedDescription))\n", exitCode: CLIExitCode.failure.rawValue)
        }
    }

    /// Help for the subcommand named in the arguments, or for `tracelens` itself.
    static func helpText(for arguments: [String]) -> String {
        let subcommands = RootCommand.configuration.subcommands
        let subcommand = arguments.lazy.compactMap { word in subcommands.first { $0.configuration.commandName == word } }.first
        return RootCommand.helpMessage(for: subcommand ?? RootCommand.self)
    }

    static func oneLine(_ text: String) -> String {
        text.split(whereSeparator: \.isNewline).joined(separator: " ")
    }
}

/// A subcommand that runs against injected dependencies and returns its stdout.
protocol CLICommand: ParsableCommand {
    func execute(_ context: CommandContext) async throws -> String
}

extension CLICommand {
    // Commands run through `TraceLensCLI.run`, never through ArgumentParser's own entry point.
    func run() throws {}
}

struct CommandContext: Sendable {
    var dependencies: CLIDependencies

    func openStore() throws -> SharedResultStore {
        try SharedResultStore(paths: dependencies.paths)
    }

    func resolve(path: String) -> URL {
        let expanded = (path as NSString).expandingTildeInPath
        return URL(fileURLWithPath: expanded, relativeTo: dependencies.workingDirectory).standardizedFileURL
    }
}

/// Shared `--json` flag.
struct OutputOptions: ParsableArguments {
    @Flag(help: "Print JSON instead of Markdown.")
    var json = false
}

struct RootCommand: ParsableCommand {
    static let configuration = CommandConfiguration(
        commandName: "tracelens",
        abstract: "Record and analyze Instruments traces of iOS apps, and read their Results.",
        discussion: """
            Results live in the store the TraceLens app uses (TRACELENS_HOME overrides its location), \
            so anything analyzed here shows up in the app's history. The app doesn't need to be running.

            Exit codes:
            \(CLIExitCode.allCases.map { "  \($0.rawValue)  \($0.meaning)" }.joined(separator: "\n"))
            """,
        subcommands: [AnalyzeCommand.self, ListCommand.self, ShowCommand.self, TargetsCommand.self, RecordCommand.self,
                      StopCommand.self, StatusCommand.self, PromptCommand.self, ExportCommand.self, DiffCommand.self])
}
