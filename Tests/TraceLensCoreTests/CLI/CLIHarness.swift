import Foundation
import TraceLensCLI
@testable import TraceLensCore

/// Runs `tracelens` commands in-process against a temporary store home, a fake subprocess
/// runner and the fixture extractor, capturing stdout, stderr and the exit code.
final class CLIHarness: Sendable {
    let home: URL
    let workingDirectory: URL
    let runner = FakeSubprocessRunner()
    let extractor: any TraceExtractor

    init(extractor: any TraceExtractor = FixtureExtractor()) throws {
        let base = FileManager.default.temporaryDirectory.appendingPathComponent("tracelens-cli-\(UUID().uuidString)")
        home = base.appendingPathComponent("home", isDirectory: true)
        workingDirectory = base.appendingPathComponent("work", isDirectory: true)
        self.extractor = extractor
        try FileManager.default.createDirectory(at: workingDirectory, withIntermediateDirectories: true)
    }

    deinit {
        try? FileManager.default.removeItem(at: home.deletingLastPathComponent())
    }

    var paths: StorePaths { StorePaths(root: home) }

    var dependencies: CLIDependencies {
        CLIDependencies(paths: paths, runner: runner, extractor: extractor,
                        workingDirectory: workingDirectory, environment: ["TRACELENS_HOME": home.path])
    }

    /// Creates an empty `.trace` bundle in the working directory; the fixture extractor serves its contents.
    @discardableResult
    func makeTrace(named name: String = "Checkout.trace") throws -> URL {
        let url = workingDirectory.appendingPathComponent(name, isDirectory: true)
        try FileManager.default.createDirectory(at: url, withIntermediateDirectories: true)
        return url
    }

    func run(_ arguments: String...) async -> CLIOutput {
        await TraceLensCLI.run(arguments, dependencies: dependencies)
    }

    /// Imports the fixture trace and returns its Result id.
    func analyzeFixture() async throws -> String {
        try makeTrace()
        let result = await run("analyze", "Checkout.trace", "--json")
        guard result.exitCode == 0 else { throw HarnessError.commandFailed(result) }
        return try result.json()["resultID"] as? String ?? { throw HarnessError.commandFailed(result) }()
    }

    enum HarnessError: Error { case commandFailed(CLIOutput) }
}

extension CLIOutput {
    func json() throws -> [String: Any] {
        try JSONSerialization.jsonObject(with: Data(stdout.utf8)) as? [String: Any] ?? [:]
    }
}

/// Records every command and answers with a canned result (exit 0, empty output by default).
final class FakeSubprocessRunner: SubprocessRunning, @unchecked Sendable {
    private let lock = NSLock()
    private var _calls: [[String]] = []
    private var responses: [String: SubprocessResult] = [:]

    var calls: [[String]] { lock.withLock { _calls } }

    /// Answers any command whose joined arguments start with `prefix`.
    func respond(to prefix: String, stdout: String, exitCode: Int32 = 0) {
        lock.withLock { responses[prefix] = SubprocessResult(exitCode: exitCode, stdout: Data(stdout.utf8), stderr: Data()) }
    }

    func run(_ executable: String, _ arguments: [String], timeout: Duration?) async throws -> SubprocessResult {
        lock.withLock {
            _calls.append([executable] + arguments)
            let joined = arguments.joined(separator: " ")
            return responses.first { joined.hasPrefix($0.key) }?.value
                ?? SubprocessResult(exitCode: 0, stdout: Data(), stderr: Data())
        }
    }
}
