import ArgumentParser
import Foundation
import TraceLensCore

extension CommandContext {
    var recordingService: RecordingService {
        RecordingService(paths: dependencies.paths, runner: dependencies.runner, processes: dependencies.recorder,
                         now: dependencies.now)
    }
}

extension RecordingPreset: ExpressibleByArgument {}

/// A `--time-limit` value: `60s`, `2m`, `90` (seconds), or `none` to record until `tracelens stop`.
struct TimeLimit: ExpressibleByArgument {
    var seconds: Int?

    init(seconds: Int?) {
        self.seconds = seconds
    }

    init?(argument: String) {
        let text = argument.trimmingCharacters(in: .whitespaces).lowercased()
        if text == "none" || text == "0" { seconds = nil; return }
        let multiplier = text.hasSuffix("m") ? 60 : 1
        let number = text.hasSuffix("m") || text.hasSuffix("s") ? String(text.dropLast()) : text
        guard let value = Int(number), value > 0 else { return nil }
        seconds = value * multiplier
    }

    var defaultValueDescription: String { seconds.map { "\($0)s" } ?? "none" }
}

struct RecordCommand: CLICommand {
    static let configuration = CommandConfiguration(
        commandName: "record",
        abstract: "Start a Recording of a Target for the user to drive, and return once tracing is live.",
        discussion: """
            Installs the build (unless --attach), starts xctrace detached and returns. The user then taps \
            through the Flow themselves; run `tracelens stop` when they're done, or after the time limit. \
            Only record a Target the user can see and has agreed to. Physical devices need --allow-device.
            """)

    @Option(help: "The Target's build id, from `tracelens targets`.")
    var target: String

    @Option(help: "The Flow label, such as checkout. Recordings of the same Flow on the same Target are comparable.")
    var flow: String

    @Option(help: "Pillars to capture: \(RecordingPreset.allCases.map(\.rawValue).joined(separator: ", ")).")
    var preset: RecordingPreset = .allPillars

    @Option(name: .customLong("time-limit"), help: "Stop on its own after this long (60s, 2m, or none).")
    var timeLimit = TimeLimit(seconds: 60)

    @Flag(help: "Attach to the app already running on the Target instead of installing and launching it.")
    var attach = false

    @Flag(name: .customLong("allow-device"), help: "Allow recording on a physical device (ask the user first).")
    var allowDevice = false

    @OptionGroup var output: OutputOptions

    func validate() throws {
        if flow.trimmingCharacters(in: .whitespaces).isEmpty { throw ValidationError("--flow can't be empty.") }
    }

    func execute(_ context: CommandContext) async throws -> String {
        let service = context.recordingService
        switch service.status() {
        case .recording(let running):
            throw CLIError(code: .recordingRunning, message: "A Recording is already running (\(Self.describe(running))). Run `tracelens stop` first.")
        case .finished(let finished):
            throw CLIError(code: .recordingRunning, message: "A Recording (\(Self.describe(finished))) reached its time limit and hasn't been stopped. Run `tracelens stop` to get its Result first.")
        case .idle:
            break
        }

        let discovery = await BuildDiscoveryService(runner: context.dependencies.runner,
                                                    derivedDataRoot: context.dependencies.derivedDataRoot).discover()
        guard let target = discovery.target(target) else {
            throw CLIError(code: .targetUnavailable, message: "No Target `\(target)`: its simulator isn't booted, its device isn't connected, or its build is gone. Run `tracelens targets`.")
        }
        let destination = target.destination
        if !destination.isSimulator && !allowDevice {
            throw CLIError(code: .deviceNotAllowed, message: "`\(target.buildID)` is a physical device (\(destination.name)). Ask the user, then pass --allow-device.")
        }
        do {
            try RecordingService.validateDestination(destination)
        } catch RecordingError.destinationNotReady(let why) {
            throw CLIError(code: .targetUnavailable, message: why)
        }
        var mode = RecordingMode.launch
        if attach {
            guard let pid = target.runningPID else {
                throw CLIError(code: .recordingFailed, message: "\(target.build.displayName) isn't running on \(destination.name), so there's nothing to attach to. Drop --attach to launch it.")
            }
            mode = .attach(pid: pid)
        }

        let flowLabel = flow.trimmingCharacters(in: .whitespaces)
        let request = RecordingRequest(target: target, label: flowLabel, flowLabel: flowLabel, preset: preset, mode: mode,
                                       timeLimitSeconds: timeLimit.seconds, origin: .cli)
        let recording: ActiveRecording
        do {
            recording = try await service.start(request)
        } catch RecordingError.alreadyRecording(let running) {
            throw CLIError(code: .recordingRunning, message: "A Recording is already running (\(Self.describe(running))). Run `tracelens stop` first.")
        } catch RecordingError.destinationNotReady(let why) {
            throw CLIError(code: .targetUnavailable, message: why)
        } catch {
            throw CLIError(code: .recordingFailed, message: "The Recording didn't start: \(TraceLensCLI.oneLine(error.localizedDescription))")
        }

        var warnings: [String] = []
        if target.build.configuration == "Debug" {
            warnings.append("\(target.build.displayName) is a Debug build: Debug timings are distorted. Prefer a Release build for numbers you compare.")
        }
        if output.json {
            return try JSONOutput.encode(RecordingJSON(recording, now: context.dependencies.now(), warnings: warnings))
        }
        let limit = recording.timeLimitSeconds.map { "\($0) s" } ?? "none"
        var lines = [
            "Recording **\(recording.sessionID)** started: Flow `\(flowLabel)` on Target `\(target.buildID)` (\(target.summary)), preset \(preset.displayName), time limit \(limit).",
        ]
        let notes = warnings.map { "Warning: \($0)" } + recording.notes.map { "Note: \($0)" }
        if !notes.isEmpty { lines += [""] + notes }
        let end = recording.timeLimitSeconds.map { " (or once the \($0) s time limit runs out)" } ?? ""
        lines += [
            "",
            "Tracing is live. Ask the user to drive the `\(flowLabel)` Flow in \(target.build.displayName) on \(destination.name) now.",
            "Next: when they say they're done\(end), run `tracelens stop`",
        ]
        return lines.joined(separator: "\n")
    }

    static func describe(_ recording: ActiveRecording) -> String {
        "Flow `\(recording.displayLabel)` on `\(recording.buildID)`"
    }
}

struct StopCommand: CLICommand {
    static let configuration = CommandConfiguration(
        commandName: "stop",
        abstract: "Stop the running Recording, analyze it and print its Result's id.",
        discussion: """
            Analyzes with the build's dSYM and stores the Result. If the Recording was already stopped \
            (the app's Stop button, or its time limit), waits for that analysis and prints the same Result.
            """)

    @OptionGroup var output: OutputOptions

    func execute(_ context: CommandContext) async throws -> String {
        let service = context.recordingService
        let recording: ActiveRecording
        switch service.status() {
        case .idle:
            return try await awaitStoppedElsewhere(service, context)
        case .recording, .finished:
            do {
                recording = try await service.stop()
            } catch RecordingError.notRecording {
                // The app stopped it in the same moment.
                return try await awaitStoppedElsewhere(service, context)
            } catch let error as RecordingError {
                if case .traceMissing = error, let stopped = service.lastStopped() { service.markCollected(recordingID: stopped.recording.sessionID) }
                throw CLIError(code: .recordingFailed, message: TraceLensCLI.oneLine(error.localizedDescription))
            }
        }

        let stored: TraceResultRecord?
        do {
            let store = try context.openStore()
            let settings = TraceLensSettings.load(from: context.dependencies.paths)
            let orchestrator = TraceAnalysisOrchestrator(extractor: context.dependencies.extractor, store: store, settings: settings.analysis)
            stored = try await service.analyzeStopped(recording, with: orchestrator).record
        } catch {
            let message = "Analysis of \(recording.traceURL.lastPathComponent) failed: \(TraceLensCLI.oneLine(error.localizedDescription))"
            service.recordFailure(message, recordingID: recording.sessionID)
            service.markCollected(recordingID: recording.sessionID)
            throw CLIError(code: .analysisFailed, message: message)
        }
        service.markCollected(recordingID: recording.sessionID)
        guard let record = stored else { throw CLIError(code: .analysisFailed, message: "The Result was not stored.") }
        return try render(record, recording: recording, stoppedElsewhere: false)
    }

    /// The Recording was stopped by the app or by its time limit: wait for whoever claimed it to store its Result.
    private func awaitStoppedElsewhere(_ service: RecordingService, _ context: CommandContext) async throws -> String {
        guard var stopped = service.lastStopped(), stopped.isPendingCLIStop else {
            throw CLIError(code: .noRecording, message: "No Recording is running. Start one with `tracelens record`.")
        }
        let clock = SuspendingClock()
        let deadline = clock.now + context.dependencies.resultWaitTimeout
        while !stopped.isSettled {
            if !stopped.isClaimerAlive {
                // Re-read once in case the claimer wrote its Result right before exiting.
                if let latest = service.lastStopped(), latest.recording.sessionID == stopped.recording.sessionID, latest.isSettled {
                    stopped = latest
                    break
                }
                let message = "The process analyzing Recording \(stopped.recording.sessionID) exited before storing a Result. Run `tracelens analyze \(stopped.recording.tracePath)` to analyze the trace."
                service.recordFailure(message, recordingID: stopped.recording.sessionID)
                service.markCollected(recordingID: stopped.recording.sessionID)
                throw CLIError(code: .analysisFailed, message: message)
            }
            guard clock.now < deadline else {
                throw CLIError(code: .analysisFailed, message: "The Recording was stopped elsewhere, but its analysis hasn't finished. Run `tracelens stop` again, or `tracelens list`.")
            }
            try await Task.sleep(for: .milliseconds(250))
            guard let latest = service.lastStopped(), latest.recording.sessionID == stopped.recording.sessionID else {
                throw CLIError(code: .noRecording, message: "No Recording is running. Start one with `tracelens record`.")
            }
            stopped = latest
        }
        service.markCollected(recordingID: stopped.recording.sessionID)
        if let failure = stopped.failure { throw CLIError(code: .analysisFailed, message: TraceLensCLI.oneLine(failure)) }
        guard let resultID = stopped.resultID, let record = try await context.openStore().record(resultID) else {
            throw CLIError(code: .resultNotFound, message: "The Recording's Result \(stopped.resultID ?? "") is no longer stored.")
        }
        return try render(record, recording: stopped.recording, stoppedElsewhere: true)
    }

    private func render(_ record: TraceResultRecord, recording: ActiveRecording, stoppedElsewhere: Bool) throws -> String {
        if output.json {
            return try JSONOutput.encode(ResultSummaryJSON(record))
        }
        var lines: [String] = []
        if stoppedElsewhere { lines += ["The Recording was already stopped (in the TraceLens app or by its time limit).", ""] }
        lines += [
            "Stopped Recording \(recording.sessionID) → Result **\(record.resultID)**",
            "",
            "Flow `\(record.flowLabel ?? record.label)` on `\(recording.buildID)`",
            "Verdict: **\(record.healthLevel.displayName)**. \(record.verdictSummary)",
            "Findings: \(record.findingCount)",
            "",
            "Next: `tracelens show \(record.resultID)`",
        ]
        return lines.joined(separator: "\n")
    }
}

struct StatusCommand: CLICommand {
    static let configuration = CommandConfiguration(
        commandName: "status",
        abstract: "Report whether a Recording is running, with its Target, Flow and elapsed time.")

    @OptionGroup var output: OutputOptions

    func execute(_ context: CommandContext) async throws -> String {
        let service = context.recordingService
        let now = context.dependencies.now()
        let status = service.status()
        if output.json {
            return try JSONOutput.encode(StatusJSON(status, now: now))
        }
        switch status {
        case .idle:
            var lines = ["Idle: no Recording is running."]
            if let stopped = service.lastStopped(), stopped.isPendingCLIStop {
                lines.append("Recording \(stopped.recording.sessionID) was stopped elsewhere; run `tracelens stop` for its Result.")
            }
            return lines.joined(separator: "\n")
        case .recording(let recording):
            let limit = recording.timeLimitSeconds.map { " of a \($0) s time limit" } ?? ""
            return """
                Recording \(recording.sessionID): Flow `\(recording.displayLabel)` on Target `\(recording.buildID)` (\(recording.destinationName)), \
                \(RecordingClock.elapsed(from: recording.startedAt, to: now)) elapsed\(limit).
                Next: when the user has finished the Flow, run `tracelens stop`
                """
        case .finished(let recording):
            return """
                Recording \(recording.sessionID): Flow `\(recording.displayLabel)` on Target `\(recording.buildID)` has finished \
                tracing (time limit reached) but hasn't been stopped.
                Next: run `tracelens stop`
                """
        }
    }
}

/// `record --json`. Field names are part of the CLI's contract.
struct RecordingJSON: Encodable {
    var recordingID: String
    var flowLabel: String?
    var buildID: String
    var destinationName: String
    var isSimulator: Bool
    var preset: String
    var buildConfiguration: String?
    var instruments: [String]
    var notes: [String]
    var warnings: [String]
    var startedAt: Date
    var elapsedSeconds: Int
    var timeLimitSeconds: Int?
    var startedFrom: String

    init(_ recording: ActiveRecording, now: Date, warnings: [String] = []) {
        recordingID = recording.sessionID
        flowLabel = recording.flowLabel
        buildID = recording.buildID
        destinationName = recording.destinationName
        isSimulator = recording.isSimulator
        preset = recording.preset.rawValue
        buildConfiguration = recording.buildConfiguration
        instruments = recording.instruments
        notes = recording.notes
        self.warnings = warnings
        startedAt = recording.startedAt
        elapsedSeconds = max(0, Int(now.timeIntervalSince(recording.startedAt)))
        timeLimitSeconds = recording.timeLimitSeconds
        startedFrom = (recording.origin ?? .app).rawValue
    }
}

/// `status --json`: `state` is idle, recording, or finished (traced to its time limit, not yet stopped).
struct StatusJSON: Encodable {
    var state: String
    var recording: RecordingJSON?

    init(_ status: RecordingStatus, now: Date) {
        switch status {
        case .idle: state = "idle"
        case .recording(let r): state = "recording"; recording = RecordingJSON(r, now: now)
        case .finished(let r): state = "finished"; recording = RecordingJSON(r, now: now)
        }
    }
}
