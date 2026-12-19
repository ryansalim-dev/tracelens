import Foundation
import Observation
import TraceLensCore

/// State behind the Record bar: discovered targets, the session options, and the live
/// recording (which may have been started by the CLI).
@Observable
@MainActor
final class RecordingModel {
    enum Phase: Equatable {
        case idle
        case starting(String)
        case recording(ActiveRecording)
        case stopping
    }

    var discovery = DiscoveryResult()
    var isDiscovering = false
    var selectedTargetID: String?
    var preset: RecordingPreset = .allPillars
    var label = ""
    var attachIfRunning = false
    var timeLimitSeconds: Int?
    var phase: Phase = .idle
    var errorMessage: String?
    /// Notes from the plan of the current or last recording (instruments left out, and why).
    var notes: [String] = []

    private let service: RecordingService
    private let discoveryService = BuildDiscoveryService()
    private weak var workspace: WorkspaceModel?
    private var watcher: Task<Void, Never>?

    init(paths: StorePaths, workspace: WorkspaceModel) {
        service = RecordingService(paths: paths)
        self.workspace = workspace
    }

    var selectedTarget: RecordTarget? {
        discovery.targets.first { $0.buildID == selectedTargetID } ?? discovery.targets.first
    }

    var isBusy: Bool { phase != .idle }

    var activeRecording: ActiveRecording? {
        if case .recording(let r) = phase { return r }
        return nil
    }

    // MARK: Discovery

    func refreshTargets() async {
        isDiscovering = true
        defer { isDiscovering = false }
        discovery = await discoveryService.discover()
        if selectedTargetID == nil || discovery.target(selectedTargetID!) == nil {
            selectedTargetID = discovery.targets.first?.buildID
        }
    }

    // MARK: Lifecycle

    /// Watches `active-recording.json` so a recording started or stopped by the CLI shows up here.
    func startWatching() {
        guard watcher == nil else { return }
        watcher = Task { [weak self] in
            while !Task.isCancelled {
                self?.syncWithSharedState()
                try? await Task.sleep(for: .seconds(1))
            }
        }
    }

    private func syncWithSharedState() {
        switch (service.status(), phase) {
        case (.recording(let r), .idle):
            phase = .recording(r)
            notes = r.notes
        case (.recording(let r), .recording(let current)) where r.sessionID != current.sessionID:
            phase = .recording(r)
            notes = r.notes
        case (.finished(let r), .recording):
            // xctrace hit its time limit (or quit); finish the Recording and analyze.
            Task { await self.finish(expected: r) }
        case (.finished(let r), .idle) where FileManager.default.fileExists(atPath: r.tracePath):
            // A time-limited Recording finished between polls; analyze and link its Result.
            Task { await self.finish(expected: r) }
        case (.idle, .recording):
            // Stopped elsewhere (the CLI); it analyzes and stores the result itself.
            phase = .idle
            Task { await self.workspace?.refreshResults() }
        default:
            break
        }
    }

    func start() async {
        guard let target = selectedTarget, !isBusy else { return }
        errorMessage = nil
        let flow = label.trimmingCharacters(in: .whitespaces)
        let mode: RecordingMode = attachIfRunning ? (target.runningPID.map { .attach(pid: $0) } ?? .launch) : .launch
        let request = RecordingRequest(target: target, label: flow.isEmpty ? "Recording \(Self.timeLabel())" : flow,
                                       flowLabel: flow.isEmpty ? nil : flow, preset: preset, mode: mode, timeLimitSeconds: timeLimitSeconds)
        phase = .starting("Preparing")
        do {
            let recording = try await service.start(request) { step in
                Task { @MainActor [weak self] in self?.phase = .starting(step) }
            }
            notes = recording.notes
            phase = .recording(recording)
        } catch {
            phase = .idle
            errorMessage = error.localizedDescription
        }
    }

    func stop() async {
        guard case .recording(let recording) = phase else { return }
        await finish(expected: recording)
    }

    private func finish(expected: ActiveRecording) async {
        guard phase != .stopping else { return }
        phase = .stopping
        do {
            let finished = try await service.stop()
            phase = .idle
            label = ""
            await workspace?.analyzeRecording(finished, using: service)
        } catch RecordingError.notRecording {
            // `tracelens stop` claimed it in the same moment; it analyzes and stores the Result itself.
            phase = .idle
            await workspace?.refreshResults()
        } catch RecordingError.stopTimedOut(let pid) {
            phase = .recording(expected)
            errorMessage = RecordingError.stopTimedOut(pid: pid).localizedDescription
        } catch {
            phase = .idle
            errorMessage = error.localizedDescription
        }
    }

    private static func timeLabel() -> String {
        Date().formatted(date: .abbreviated, time: .shortened)
    }
}
