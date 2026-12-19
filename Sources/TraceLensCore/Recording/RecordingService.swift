import Darwin
import notify
import Foundation

/// How the recorded app is started.
public enum RecordingMode: Sendable, Codable, Hashable {
    /// Install the build and let xctrace launch it.
    case launch
    /// Attach to a process that is already running.
    case attach(pid: Int32)
}

public struct RecordingRequest: Sendable {
    public var target: RecordTarget
    /// The Result's label (and xctrace run name).
    public var label: String
    /// The Flow this Recording exercises; nil when the person gave none, so unnamed
    /// Recordings never look comparable to each other.
    public var flowLabel: String?
    public var preset: RecordingPreset
    public var mode: RecordingMode
    public var timeLimitSeconds: Int?
    public var environment: [String: String]

    public init(target: RecordTarget, label: String, flowLabel: String? = nil, preset: RecordingPreset = .allPillars,
                mode: RecordingMode = .launch, timeLimitSeconds: Int? = nil, environment: [String: String] = [:]) {
        self.target = target
        self.label = label
        self.flowLabel = flowLabel
        self.preset = preset
        self.mode = mode
        self.timeLimitSeconds = timeLimitSeconds
        self.environment = environment
    }
}

/// The live session, persisted to `active-recording.json` so the app and CLI share it.
public struct ActiveRecording: Sendable, Codable, Hashable {
    public var sessionID: String
    public var pid: Int32
    public var tracePath: String
    public var logPath: String
    public var label: String
    public var buildID: String
    public var destinationUDID: String
    public var destinationName: String
    public var isSimulator: Bool
    public var appPath: String
    public var bundleID: String
    public var dsymPath: String?
    public var preset: RecordingPreset
    public var instruments: [String]
    public var notes: [String]
    public var startedAt: Date
    public var timeLimitSeconds: Int?
    /// Optional so `active-recording.json` files written before these fields existed still decode.
    public var buildConfiguration: String?
    public var binaryID: String?
    public var flowLabel: String?

    public var traceURL: URL { URL(fileURLWithPath: tracePath) }

    /// The analysis request for the finished trace, with the sibling dSYM attached.
    public var analysisRequest: AnalysisRequest {
        AnalysisRequest(traceURL: traceURL, label: label, source: .recorded(buildID: buildID),
                        metadata: metadata, dsym: dsymPath.map { URL(fileURLWithPath: $0) })
    }

    /// The Flow, Target, Preset and build this Recording's Result remembers.
    public var metadata: RecordingMetadata {
        RecordingMetadata(flowLabel: flowLabel, buildID: buildID, preset: preset,
                          buildConfiguration: buildConfiguration, binaryID: binaryID)
    }
}

public enum RecordingStatus: Sendable, Hashable {
    case idle
    case recording(ActiveRecording)
    /// xctrace exited on its own (time limit reached, or it failed); the session still needs `stop`.
    case finished(ActiveRecording)
}

public enum RecordingError: Error, LocalizedError, Sendable {
    case alreadyRecording(ActiveRecording)
    case notRecording
    case destinationNotReady(String)
    case installFailed(String)
    case startFailed(String)
    case startTimedOut(log: String)
    case stopTimedOut(pid: Int32)
    case traceMissing(String)

    public var errorDescription: String? {
        switch self {
        case .alreadyRecording(let r): "A recording is already running (\"\(r.label)\" on \(r.destinationName), pid \(r.pid)). Stop it first."
        case .notRecording: "No recording is running."
        case .destinationNotReady(let why): why
        case .installFailed(let output): "Could not install the app: \(output.prefix(500))"
        case .startFailed(let log): "xctrace stopped before tracing started:\n\(log.suffix(1200))"
        case .startTimedOut(let log): "Tracing did not start in time. xctrace said:\n\(log.suffix(1200))"
        case .stopTimedOut(let pid): "xctrace (pid \(pid)) is still finalizing the trace. Wait and run stop again; TraceLens never force-kills it."
        case .traceMissing(let path): "xctrace exited but no trace was written at \(path)."
        }
    }
}

/// Starts and stops `xctrace record` sessions. The xctrace process runs detached in
/// its own session, so a recording started by the CLI survives the CLI exiting and
/// can be stopped from the app (and the other way round).
public struct RecordingService: Sendable {
    public var paths: StorePaths
    public var runner: any SubprocessRunning
    public var startTimeout: Duration
    public var stopTimeout: Duration

    public init(paths: StorePaths = .default, runner: any SubprocessRunning = ProcessSubprocessRunner(),
                startTimeout: Duration = .seconds(120), stopTimeout: Duration = .seconds(300)) {
        self.paths = paths
        self.runner = runner
        self.startTimeout = startTimeout
        self.stopTimeout = stopTimeout
    }

    // MARK: Status

    public func active() -> ActiveRecording? {
        guard let data = try? Data(contentsOf: paths.activeRecording) else { return nil }
        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = .iso8601
        return try? decoder.decode(ActiveRecording.self, from: data)
    }

    public func status() -> RecordingStatus {
        guard let recording = active() else { return .idle }
        return Self.isRecorderAlive(recording.pid) ? .recording(recording) : .finished(recording)
    }

    // MARK: Plan

    public func availableInstruments() async -> Set<String>? {
        guard let output = try? await runner.xcrun(["xctrace", "list", "instruments"], timeout: .seconds(60)) else { return nil }
        let set = DiscoveryParsers.instruments(xctraceList: output.stdoutString)
        return set.isEmpty ? nil : set
    }

    public func plan(for request: RecordingRequest) async -> RecordingPlan {
        RecordingPlan.make(preset: request.preset, simulator: request.target.destination.isSimulator,
                           available: await availableInstruments())
    }

    /// The full `xctrace record` argument list (after `xctrace`).
    public static func arguments(request: RecordingRequest, plan: RecordingPlan, output: URL, notification: String) -> [String] {
        var args = ["record", "--device", request.target.destination.udid, "--template", plan.template]
        for instrument in plan.instruments { args += ["--instrument", instrument] }
        args += ["--run-name", request.label, "--output", output.path,
                 "--notify-tracing-started", notification, "--no-prompt"]
        if let limit = request.timeLimitSeconds, limit > 0 { args += ["--time-limit", "\(limit)s"] }
        switch request.mode {
        case .attach(let pid):
            args += ["--attach", String(pid)]
        case .launch:
            for (key, value) in request.environment.sorted(by: { $0.key < $1.key }) { args += ["--env", "\(key)=\(value)"] }
            args += ["--launch", "--", request.target.build.appPath]
        }
        return args
    }

    // MARK: Start

    /// Installs the build if needed, spawns xctrace and returns once tracing is live.
    public func start(_ request: RecordingRequest, progress: (@Sendable (String) -> Void)? = nil) async throws -> ActiveRecording {
        switch status() {
        case .recording(let r): throw RecordingError.alreadyRecording(r)
        case .finished: clearActive()
        case .idle: break
        }
        let destination = request.target.destination
        guard destination.state != .offline else {
            throw RecordingError.destinationNotReady("\(destination.name) is offline. Connect it and unlock it.")
        }
        if destination.developerModeEnabled == false {
            throw RecordingError.destinationNotReady("Developer Mode is off on \(destination.name). Turn it on in Settings › Privacy & Security.")
        }
        try paths.createDirectories()

        let plan = await plan(for: request)
        if case .launch = request.mode {
            progress?("Installing \(request.target.build.displayName) on \(destination.name)")
            try await install(request.target)
        }

        let sessionID = Self.makeSessionID()
        let trace = paths.traces.appendingPathComponent("\(sessionID).trace")
        let log = paths.traces.appendingPathComponent("\(sessionID).log")
        let notification = "dev.tracelens.recording.started.\(sessionID)"
        let xctrace = try await xctracePath()
        let args = Self.arguments(request: request, plan: plan, output: trace, notification: notification)

        var token: Int32 = 0
        let registered = notify_register_check(notification, &token) == 0
        defer { if registered { notify_cancel(token) } }
        if registered { var check: Int32 = 0; notify_check(token, &check) }  // the first check always fires

        progress?("Starting xctrace")
        let pid = try Self.spawnDetached(executable: xctrace, arguments: args, log: log)
        let recording = Self.makeActiveRecording(request: request, plan: plan, sessionID: sessionID, pid: pid,
                                                 trace: trace, log: log, startedAt: Date())
        try writeActive(recording)

        // Wait for the Darwin notification (or xctrace's own "started" line) so the
        // person never exercises the app before tracing is live.
        let clock = SuspendingClock()  // time asleep does not count toward the timeout
        let deadline = clock.now + startTimeout
        while clock.now < deadline {
            if registered {
                var check: Int32 = 0
                if notify_check(token, &check) == 0, check != 0 { return recording }
            }
            let text = (try? String(contentsOf: log, encoding: .utf8)) ?? ""
            if text.contains("Ctrl-C to stop") || text.contains("Recording started") { return recording }
            if !Self.isRecorderAlive(pid) {
                clearActive()
                throw RecordingError.startFailed(text)
            }
            try await Task.sleep(for: .milliseconds(100))
        }
        let text = (try? String(contentsOf: log, encoding: .utf8)) ?? ""
        _ = kill(pid, SIGINT)
        clearActive()
        throw RecordingError.startTimedOut(log: text)
    }

    /// The session record `start` persists, carrying the Flow, Target, Preset and build
    /// the Result will remember. The binary id is read only when TraceLens installs the
    /// build itself: an attached process may be running an older build.
    static func makeActiveRecording(request: RecordingRequest, plan: RecordingPlan, sessionID: String, pid: Int32,
                                    trace: URL, log: URL, startedAt: Date) -> ActiveRecording {
        let destination = request.target.destination
        let build = request.target.build
        let binaryID: String? = if case .launch = request.mode {
            BinaryIdentifier.identify(executable: build.executableURL)
        } else {
            nil
        }
        return ActiveRecording(
            sessionID: sessionID, pid: pid, tracePath: trace.path, logPath: log.path, label: request.label,
            buildID: request.target.buildID, destinationUDID: destination.udid, destinationName: destination.name,
            isSimulator: destination.isSimulator, appPath: build.appPath, bundleID: build.bundleID,
            dsymPath: build.dsymPath, preset: request.preset, instruments: plan.instruments, notes: plan.notes,
            startedAt: startedAt, timeLimitSeconds: request.timeLimitSeconds,
            buildConfiguration: build.configuration, binaryID: binaryID, flowLabel: request.flowLabel)
    }

    func install(_ target: RecordTarget) async throws {
        do {
            if target.destination.isSimulator {
                _ = try await runner.xcrun(["simctl", "install", target.destination.udid, target.build.appPath], timeout: .seconds(180))
            } else {
                _ = try await runner.xcrun(["devicectl", "device", "install", "app", "--device", target.destination.udid,
                                            target.build.appPath], timeout: .seconds(300))
            }
        } catch {
            throw RecordingError.installFailed(error.localizedDescription)
        }
    }

    func xctracePath() async throws -> String {
        let output = try await runner.xcrun(["--find", "xctrace"], timeout: .seconds(30))
        let path = output.stdoutString.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !path.isEmpty else { throw RecordingError.startFailed("xcrun could not find xctrace. Is Xcode 27 selected (xcode-select -p)?") }
        return path
    }

    // MARK: Stop

    /// Sends SIGINT (never SIGKILL) so Instruments finalizes the bundle, waits for xctrace
    /// to exit, clears `active-recording.json` and returns the finished session.
    @discardableResult
    public func stop(progress: (@Sendable (String) -> Void)? = nil) async throws -> ActiveRecording {
        guard let recording = active() else { throw RecordingError.notRecording }
        if Self.isRecorderAlive(recording.pid) {
            progress?("Stopping and finalizing the trace")
            _ = kill(recording.pid, SIGINT)
            let clock = SuspendingClock()  // time asleep does not count toward the timeout
            let deadline = clock.now + stopTimeout
            while Self.isRecorderAlive(recording.pid) {
                guard clock.now < deadline else { throw RecordingError.stopTimedOut(pid: recording.pid) }
                try await Task.sleep(for: .milliseconds(200))
            }
        }
        clearActive()
        guard FileManager.default.fileExists(atPath: recording.tracePath) else {
            let log = (try? String(contentsOfFile: recording.logPath, encoding: .utf8)) ?? ""
            throw RecordingError.traceMissing(recording.tracePath + (log.isEmpty ? "" : "\n\(log.suffix(800))"))
        }
        return recording
    }

    /// Drops a session whose xctrace is gone without touching any process.
    public func clearActive() {
        try? FileManager.default.removeItem(at: paths.activeRecording)
    }

    func writeActive(_ recording: ActiveRecording) throws {
        let encoder = JSONEncoder()
        encoder.outputFormatting = [.prettyPrinted, .sortedKeys, .withoutEscapingSlashes]
        encoder.dateEncodingStrategy = .iso8601
        try encoder.encode(recording).write(to: paths.activeRecording, options: .atomic)
    }

    // MARK: Process helpers

    static func makeSessionID() -> String {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "en_US_POSIX")
        formatter.dateFormat = "yyyyMMdd_HHmmss"
        return "rec_\(formatter.string(from: Date()))_\(String(UInt32.random(in: 0...0xFFFF), radix: 16))"
    }

    /// Spawns in a new session (setsid) with stdout and stderr going to `log`.
    static func spawnDetached(executable: String, arguments: [String], log: URL) throws -> Int32 {
        var attr: posix_spawnattr_t?
        posix_spawnattr_init(&attr)
        defer { posix_spawnattr_destroy(&attr) }
        posix_spawnattr_setflags(&attr, Int16(POSIX_SPAWN_SETSID))

        var actions: posix_spawn_file_actions_t?
        posix_spawn_file_actions_init(&actions)
        defer { posix_spawn_file_actions_destroy(&actions) }
        posix_spawn_file_actions_addopen(&actions, 0, "/dev/null", O_RDONLY, 0)
        posix_spawn_file_actions_addopen(&actions, 1, log.path, O_WRONLY | O_CREAT | O_TRUNC, 0o644)
        posix_spawn_file_actions_adddup2(&actions, 1, 2)

        let argv: [UnsafeMutablePointer<CChar>?] = ([executable] + arguments).map { strdup($0) } + [nil]
        defer { argv.forEach { free($0) } }
        var pid: pid_t = 0
        let status = posix_spawn(&pid, executable, &actions, &attr, argv, environ)
        guard status == 0 else { throw RecordingError.startFailed(String(cString: strerror(status))) }
        return pid
    }

    /// True while the pid is a live xctrace. Reaps it when it is our own child, so an
    /// exited child is not mistaken for a running one; checks the executable name so a
    /// reused pid from a stale session is not signalled.
    public static func isRecorderAlive(_ pid: Int32) -> Bool {
        guard pid > 0 else { return false }
        var status: Int32 = 0
        let reaped = waitpid(pid, &status, WNOHANG)
        if reaped == pid { return false }
        if reaped == -1 && errno != ECHILD { return false }
        guard kill(pid, 0) == 0 || errno == EPERM else { return false }
        var buffer = [CChar](repeating: 0, count: Int(MAXPATHLEN))
        guard proc_pidpath(pid, &buffer, UInt32(buffer.count)) > 0 else { return true }
        let path = buffer.withUnsafeBufferPointer { String(cString: $0.baseAddress!) }
        return path.hasSuffix("/xctrace")
    }
}
