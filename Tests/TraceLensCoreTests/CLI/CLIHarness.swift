import Foundation
import TraceLensCLI
@testable import TraceLensCore

/// Runs `tracelens` commands in-process against a temporary store home, a fake subprocess
/// runner and the fixture extractor, capturing stdout, stderr and the exit code.
final class CLIHarness: @unchecked Sendable {
    let home: URL
    let workingDirectory: URL
    let derivedData: URL
    let runner = FakeSubprocessRunner()
    let recorder = FakeRecorder()
    let clock = FakeClock()
    var resultWaitTimeout: Duration = .seconds(120)
    let extractor: any TraceExtractor

    init(extractor: any TraceExtractor = FixtureExtractor()) throws {
        let base = FileManager.default.temporaryDirectory.appendingPathComponent("tracelens-cli-\(UUID().uuidString)")
        home = base.appendingPathComponent("home", isDirectory: true)
        workingDirectory = base.appendingPathComponent("work", isDirectory: true)
        derivedData = base.appendingPathComponent("DerivedData", isDirectory: true)
        self.extractor = extractor
        try FileManager.default.createDirectory(at: workingDirectory, withIntermediateDirectories: true)
    }

    deinit {
        try? FileManager.default.removeItem(at: home.deletingLastPathComponent())
    }

    var paths: StorePaths { StorePaths(root: home) }

    var dependencies: CLIDependencies {
        CLIDependencies(paths: paths, runner: runner, extractor: extractor,
                        workingDirectory: workingDirectory, environment: ["TRACELENS_HOME": home.path],
                        derivedDataRoot: derivedData, recorder: recorder, now: { [clock] in clock.now },
                        resultWaitTimeout: resultWaitTimeout)
    }

    /// Creates an empty `.trace` bundle in the working directory; the fixture extractor serves its contents.
    @discardableResult
    func makeTrace(named name: String = "Checkout.trace") throws -> URL {
        let url = workingDirectory.appendingPathComponent(name, isDirectory: true)
        try FileManager.default.createDirectory(at: url, withIntermediateDirectories: true)
        return url
    }

    /// Creates `DerivedData/<project>/Build/Products/<configuration>-<platform>/<name>.app`, with a sibling dSYM if asked.
    func makeBuild(_ name: String, bundleID: String, configuration: String = "Debug", platform: String = "iphonesimulator",
                   dsym: Bool = false, project: String = "App-abc") throws {
        let products = derivedData.appendingPathComponent("\(project)/Build/Products/\(configuration)-\(platform)", isDirectory: true)
        let app = products.appendingPathComponent("\(name).app", isDirectory: true)
        try FileManager.default.createDirectory(at: app, withIntermediateDirectories: true)
        let plist: [String: Any] = ["CFBundleIdentifier": bundleID, "CFBundleExecutable": name, "CFBundleName": name]
        try PropertyListSerialization.data(fromPropertyList: plist, format: .binary, options: 0)
            .write(to: app.appendingPathComponent("Info.plist"))
        try Data([0]).write(to: app.appendingPathComponent(name))
        if dsym {
            try FileManager.default.createDirectory(at: products.appendingPathComponent("\(name).app.dSYM"), withIntermediateDirectories: true)
        }
    }

    /// Scripts `simctl` and `devicectl` with the Xcode 27.2 discovery fixtures: one booted simulator
    /// and one physical device (offline as captured, or connected when asked).
    func respondWithDiscoveryFixtures(deviceConnected: Bool = false) throws {
        runner.respond(to: "simctl list devices booted", stdout: try DiscoveryFixtures.text("simctl-list-devices-booted.json"))
        runner.respond(to: "simctl spawn", stdout: try DiscoveryFixtures.text("simctl-launchctl-list.txt"))
        var devicectl = try DiscoveryFixtures.text("devicectl-list-devices.json")
        if deviceConnected {
            devicectl = devicectl.replacingOccurrences(of: "\"state\": \"unavailable\"", with: "\"state\": \"connected\"")
        }
        runner.respond(to: "devicectl list devices", jsonOutput: Data(devicectl.utf8))
        runner.respond(to: "devicectl device info processes", jsonOutput: Data(#"{"result":{"runningProcesses":[]}}"#.utf8))
    }

    /// Discovery fixtures plus HitchyCart built for the simulator and for devices, with `xctrace`
    /// resolvable, so `record` can start on either Target.
    func prepareRecording(deviceConnected: Bool = true, simulatorConfiguration: String = "Release") throws {
        try respondWithDiscoveryFixtures(deviceConnected: deviceConnected)
        try makeBuild("HitchyCart", bundleID: "dev.tracelens.samples.HitchyCart", configuration: simulatorConfiguration,
                      platform: "iphonesimulator", dsym: true)
        try makeBuild("HitchyCart", bundleID: "dev.tracelens.samples.HitchyCart", configuration: "Debug", platform: "iphoneos")
        runner.respond(to: "--find xctrace", stdout: "/Applications/Xcode.app/usr/bin/xctrace\n")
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
    private var jsonOutputs: [String: Data] = [:]

    var calls: [[String]] { lock.withLock { _calls } }

    /// Answers any command whose joined arguments start with `prefix`.
    func respond(to prefix: String, stdout: String, exitCode: Int32 = 0) {
        lock.withLock { responses[prefix] = SubprocessResult(exitCode: exitCode, stdout: Data(stdout.utf8), stderr: Data()) }
    }

    /// Answers any command whose joined arguments start with `prefix` by writing `data` to the path
    /// after its `--json-output` flag, as `devicectl` does.
    func respond(to prefix: String, jsonOutput data: Data) {
        lock.withLock { jsonOutputs[prefix] = data }
    }

    func run(_ executable: String, _ arguments: [String], timeout: Duration?) async throws -> SubprocessResult {
        let (result, jsonOutput) = lock.withLock {
            _calls.append([executable] + arguments)
            let joined = arguments.joined(separator: " ")
            let result = responses.first { joined.hasPrefix($0.key) }?.value
                ?? SubprocessResult(exitCode: 0, stdout: Data(), stderr: Data())
            return (result, jsonOutputs.first { joined.hasPrefix($0.key) }?.value)
        }
        if let jsonOutput, let flag = arguments.firstIndex(of: "--json-output"), flag + 1 < arguments.count {
            try jsonOutput.write(to: URL(fileURLWithPath: arguments[flag + 1]))
        }
        return result
    }
}

/// Stands in for the detached `xctrace record`: "starts tracing" as soon as it is spawned, and
/// writes the trace bundle when interrupted or when its time limit runs out.
final class FakeRecorder: RecorderProcessControl, @unchecked Sendable {
    private let lock = NSLock()
    private var nextPID: Int32 = 50_000
    private var alive: Set<Int32> = []
    private var outputs: [Int32: URL] = [:]
    private var _spawned: [[String]] = []
    private var _interrupted: [Int32] = []
    private var _finishOnInterrupt = true
    private var _failStart = false

    /// The arguments of every xctrace spawned.
    var spawned: [[String]] { lock.withLock { _spawned } }
    var interrupted: [Int32] { lock.withLock { _interrupted } }

    /// When false, `interrupt` records SIGINT without finishing xctrace until `finish(_:)` is called.
    var finishOnInterrupt: Bool {
        get { lock.withLock { _finishOnInterrupt } }
        set { lock.withLock { _finishOnInterrupt = newValue } }
    }

    /// When true, the next spawn exits immediately without printing "Recording started".
    var failStart: Bool {
        get { lock.withLock { _failStart } }
        set { lock.withLock { _failStart = newValue } }
    }

    func spawnDetached(executable: String, arguments: [String], log: URL) throws -> Int32 {
        let shouldFail = lock.withLock { _failStart }
        if shouldFail {
            try "xctrace: simulated start failure\n".write(to: log, atomically: true, encoding: .utf8)
            return lock.withLock {
                nextPID += 1
                _spawned.append(arguments)
                return nextPID
            }
        }
        try "Starting recording with the Time Profiler template. Ctrl-C to stop the recording.\n"
            .write(to: log, atomically: true, encoding: .utf8)
        return lock.withLock {
            nextPID += 1
            alive.insert(nextPID)
            _spawned.append(arguments)
            if let flag = arguments.firstIndex(of: "--output") { outputs[nextPID] = URL(fileURLWithPath: arguments[flag + 1]) }
            return nextPID
        }
    }

    func isAlive(_ pid: Int32) -> Bool { lock.withLock { alive.contains(pid) } }

    func interrupt(_ pid: Int32) {
        let shouldFinish = lock.withLock {
            _interrupted.append(pid)
            return _finishOnInterrupt
        }
        if shouldFinish { finish(pid) }
    }

    /// xctrace exits on its own, as when the time limit runs out.
    func finish(_ pid: Int32) {
        let output = lock.withLock { alive.remove(pid) == nil ? nil : outputs[pid] }
        if let output { try? FileManager.default.createDirectory(at: output, withIntermediateDirectories: true) }
    }
}

final class FakeClock: @unchecked Sendable {
    private let lock = NSLock()
    private var _now = Date(timeIntervalSince1970: 1_800_000_000)
    var now: Date { lock.withLock { _now } }
    func advance(by seconds: TimeInterval) { lock.withLock { _now += seconds } }
}
