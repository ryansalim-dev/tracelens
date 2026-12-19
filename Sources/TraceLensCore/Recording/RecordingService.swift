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

/// Who started a Recording.
public enum RecordingOrigin: String, Sendable, Codable, Hashable {
    case app
    /// `tracelens record`: a coding agent is waiting on `tracelens stop` for its Result.
    case cli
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
    public var origin: RecordingOrigin

    public init(target: RecordTarget, label: String, flowLabel: String? = nil, preset: RecordingPreset = .allPillars,
                mode: RecordingMode = .launch, timeLimitSeconds: Int? = nil, environment: [String: String] = [:],
                origin: RecordingOrigin = .app) {
        self.target = target
        self.label = label
        self.flowLabel = flowLabel
        self.preset = preset
        self.mode = mode
        self.timeLimitSeconds = timeLimitSeconds
        self.environment = environment
        self.origin = origin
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
    /// Nil in files written before the CLI could record; those came from the app.
    public var origin: RecordingOrigin?

    public var startedFromCLI: Bool { origin == .cli }

    /// The Flow label when set, otherwise the Recording's label.
    public var displayLabel: String { flowLabel ?? label }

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

/// A Recording after it stopped, persisted to `last-recording.json`. It links the Recording
/// to the Result its analysis stored, so `tracelens stop` returns that Result even when the
/// Recording was stopped by the app or by its time limit.
///
/// Encoded flat (the Recording's own fields plus the link's), so stopping claims a Recording
/// by atomically renaming `active-recording.json` to `last-recording.json`.
public struct StoppedRecording: Sendable, Codable, Hashable {
    public var recording: ActiveRecording
    /// Set once the analysis stored its Result.
    public var resultID: String?
    /// Set when the trace could not be finalized or analyzed.
    public var failure: String?
    /// Set once `tracelens stop` has printed the outcome, so it is handed back only once.
    public var collected: Bool
    /// PID of the process that claimed this Recording, so a waiting `tracelens stop` fails
    /// promptly if that process exits before settling it.
    public var claimerPID: Int32?

    public var isSettled: Bool { resultID != nil || failure != nil }
    /// True when this Recording was started by the CLI and `tracelens stop` hasn't collected its outcome yet.
    public var isPendingCLIStop: Bool { recording.startedFromCLI && !collected }
    /// True while the claiming process is still alive (or unknown in older files).
    public var isClaimerAlive: Bool {
        guard let pid = claimerPID, pid > 0 else { return true }
        return kill(pid, 0) == 0 || errno == EPERM
    }

    public init(recording: ActiveRecording, resultID: String? = nil, failure: String? = nil,
                collected: Bool = false, claimerPID: Int32? = nil) {
        self.recording = recording
        self.resultID = resultID
        self.failure = failure
        self.collected = collected
        self.claimerPID = claimerPID
    }

    private enum CodingKeys: String, CodingKey { case resultID, failure, collected, claimerPID }

    public init(from decoder: Decoder) throws {
        recording = try ActiveRecording(from: decoder)
        let container = try decoder.container(keyedBy: CodingKeys.self)
        resultID = try container.decodeIfPresent(String.self, forKey: .resultID)
        failure = try container.decodeIfPresent(String.self, forKey: .failure)
        collected = try container.decodeIfPresent(Bool.self, forKey: .collected) ?? false
        claimerPID = try container.decodeIfPresent(Int32.self, forKey: .claimerPID)
    }

    public func encode(to encoder: Encoder) throws {
        try recording.encode(to: encoder)
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encodeIfPresent(resultID, forKey: .resultID)
        try container.encodeIfPresent(failure, forKey: .failure)
        try container.encode(collected, forKey: .collected)
        try container.encodeIfPresent(claimerPID, forKey: .claimerPID)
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
    public var processes: any RecorderProcessControl
    public var startTimeout: Duration
    public var stopTimeout: Duration
    /// Stamps a Recording's start time.
    public var now: @Sendable () -> Date

    public init(paths: StorePaths = .default, runner: any SubprocessRunning = ProcessSubprocessRunner(),
                processes: any RecorderProcessControl = LiveRecorderProcessControl(),
                startTimeout: Duration = .seconds(120), stopTimeout: Duration = .seconds(300),
                now: @escaping @Sendable () -> Date = { Date() }) {
        self.now = now
        self.paths = paths
        self.runner = runner
        self.processes = processes
        self.startTimeout = startTimeout
        self.stopTimeout = stopTimeout
    }

    // MARK: Status

    public func active() -> ActiveRecording? {
        guard let data = try? Data(contentsOf: paths.activeRecording) else { return nil }
        return try? Self.decoder.decode(ActiveRecording.self, from: data)
    }

    public func status() -> RecordingStatus {
        guard let recording = active() else { return .idle }
        return processes.isAlive(recording.pid) ? .recording(recording) : .finished(recording)
    }

    /// The most recently stopped Recording and the Result it produced, if any.
    public func lastStopped() -> StoppedRecording? {
        guard let data = try? Data(contentsOf: paths.lastRecording) else { return nil }
        return try? Self.decoder.decode(StoppedRecording.self, from: data)
    }

    /// Links a stopped Recording to the Result its analysis stored.
    public func recordResult(_ resultID: String, recordingID: String) {
        updateLastStopped(recordingID: recordingID) { $0.resultID = resultID }
    }

    /// Records why a stopped Recording produced no Result.
    public func recordFailure(_ message: String, recordingID: String) {
        updateLastStopped(recordingID: recordingID) { $0.failure = message }
    }

    /// Marks a stopped Recording's outcome as collected by `tracelens stop`.
    public func markCollected(recordingID: String) {
        updateLastStopped(recordingID: recordingID) { $0.collected = true }
    }

    private func updateLastStopped(recordingID: String, _ change: (inout StoppedRecording) -> Void) {
        guard var stopped = lastStopped(), stopped.recording.sessionID == recordingID else { return }
        change(&stopped)
        try? Self.encoder.encode(stopped).write(to: paths.lastRecording, options: .atomic)
    }

    /// Rejects destinations that are offline or have Developer Mode turned off.
    public static func validateDestination(_ destination: RecordingDestination) throws {
        guard destination.state != .offline else {
            throw RecordingError.destinationNotReady("\(destination.name) is offline. Connect it and unlock it.")
        }
        if destination.developerModeEnabled == false {
            throw RecordingError.destinationNotReady("Developer Mode is off on \(destination.name). Turn it on in Settings › Privacy & Security.")
        }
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
        case .recording(let r):
            throw RecordingError.alreadyRecording(r)
        case .finished(let r) where r.startedFromCLI && FileManager.default.fileExists(atPath: r.tracePath):
            throw RecordingError.alreadyRecording(r)
        case .finished:
            clearActive()
        case .idle:
            break
        }
        let destination = request.target.destination
        try Self.validateDestination(destination)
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
        // A new Recording supersedes any uncollected outcome from an earlier one, so a failed start
        // can't make a subsequent `tracelens stop` return an older Recording's Result.
        try? FileManager.default.removeItem(at: paths.lastRecording)
        let pid = try processes.spawnDetached(executable: xctrace, arguments: args, log: log)
        let recording = Self.makeActiveRecording(request: request, plan: plan, sessionID: sessionID, pid: pid,
                                                 trace: trace, log: log, startedAt: now())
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
            if !processes.isAlive(pid) {
                clearActive()
                throw RecordingError.startFailed(text)
            }
            try await Task.sleep(for: .milliseconds(100))
        }
        let text = (try? String(contentsOf: log, encoding: .utf8)) ?? ""
        processes.interrupt(pid)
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
            buildConfiguration: build.configuration, binaryID: binaryID, flowLabel: request.flowLabel,
            origin: request.origin)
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

    /// Claims the Recording atomically by moving `active-recording.json` to `last-recording.json`,
    /// sends SIGINT once (never SIGKILL) so Instruments finalizes the bundle, and waits for xctrace
    /// to exit. Claiming first guarantees that if the app and the CLI stop at once, only one sends
    /// SIGINT; the other gets `notRecording` and waits on `last-recording.json` for the claimer's
    /// Result. The caller analyzes the returned Recording and links its Result via `analyzeStopped`.
    @discardableResult
    public func stop(progress: (@Sendable (String) -> Void)? = nil) async throws -> ActiveRecording {
        guard let recording = active() else { throw RecordingError.notRecording }
        guard rename(paths.activeRecording.path, paths.lastRecording.path) == 0 else { throw RecordingError.notRecording }
        updateLastStopped(recordingID: recording.sessionID) { $0.claimerPID = getpid() }
        if processes.isAlive(recording.pid) {
            progress?("Stopping and finalizing the trace")
            processes.interrupt(recording.pid)
            let clock = SuspendingClock()  // time asleep does not count toward the timeout
            let deadline = clock.now + stopTimeout
            while processes.isAlive(recording.pid) {
                guard clock.now < deadline else {
                    _ = rename(paths.lastRecording.path, paths.activeRecording.path)
                    throw RecordingError.stopTimedOut(pid: recording.pid)
                }
                try await Task.sleep(for: .milliseconds(200))
            }
        }
        guard FileManager.default.fileExists(atPath: recording.tracePath) else {
            let log = (try? String(contentsOfFile: recording.logPath, encoding: .utf8)) ?? ""
            let error = RecordingError.traceMissing(recording.tracePath + (log.isEmpty ? "" : "\n\(log.suffix(800))"))
            recordFailure(error.localizedDescription, recordingID: recording.sessionID)
            throw error
        }
        return recording
    }

    /// Analyzes a Recording this process stopped (claimed), stores its Result and links it from
    /// `last-recording.json`, so a `tracelens stop` waiting on it gets the same Result.
    public func analyzeStopped(
        _ recording: ActiveRecording, with orchestrator: TraceAnalysisOrchestrator,
        progress: (@Sendable (AnalysisProgress) -> Void)? = nil
    ) async throws -> (record: TraceResultRecord?, trace: AnalyzedTrace) {
        do {
            let result = try await orchestrator.analyzeAndStore(recording.analysisRequest, progress: progress)
            if let record = result.record {
                recordResult(record.resultID, recordingID: recording.sessionID)
            } else {
                recordFailure("The Result was not stored.", recordingID: recording.sessionID)
            }
            return result
        } catch {
            recordFailure("Analysis of \(recording.traceURL.lastPathComponent) failed: \(error.localizedDescription)",
                          recordingID: recording.sessionID)
            throw error
        }
    }

    /// Drops a session whose xctrace is gone without touching any process.
    public func clearActive() {
        try? FileManager.default.removeItem(at: paths.activeRecording)
    }

    func writeActive(_ recording: ActiveRecording) throws {
        try Self.encoder.encode(recording).write(to: paths.activeRecording, options: .atomic)
    }

    private static var encoder: JSONEncoder {
        let encoder = JSONEncoder()
        encoder.outputFormatting = [.prettyPrinted, .sortedKeys, .withoutEscapingSlashes]
        encoder.dateEncodingStrategy = .iso8601
        return encoder
    }

    private static var decoder: JSONDecoder {
        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = .iso8601
        return decoder
    }

    // MARK: Process helpers

    static func makeSessionID() -> String {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "en_US_POSIX")
        formatter.dateFormat = "yyyyMMdd_HHmmss"
        return "rec_\(formatter.string(from: Date()))_\(String(UInt32.random(in: 0...0xFFFF), radix: 16))"
    }

    /// True while the pid is a live xctrace.
    public static func isRecorderAlive(_ pid: Int32) -> Bool {
        LiveRecorderProcessControl.isRecorderAlive(pid)
    }
}
