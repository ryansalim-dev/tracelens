import AppKit
import Foundation
import Observation
import TraceLensCore
import UniformTypeIdentifiers

enum WorkspaceSection: String, CaseIterable, Identifiable, Hashable {
    case findings, callTree, hangs, swiftUI, concurrency, compare

    var id: String { rawValue }

    var title: String {
        switch self {
        case .findings: "Findings"
        case .callTree: "Call Tree"
        case .hangs: "Hangs & Hitches"
        case .swiftUI: "SwiftUI"
        case .concurrency: "Concurrency"
        case .compare: "Compare / Diff"
        }
    }

    var systemImage: String {
        switch self {
        case .findings: "exclamationmark.triangle"
        case .callTree: "list.bullet.indent"
        case .hangs: "hourglass"
        case .swiftUI: "swift"
        case .concurrency: "arrow.triangle.branch"
        case .compare: "arrow.left.arrow.right"
        }
    }

    /// Sections that arrive in later milestones.
    var isAvailable: Bool {
        switch self {
        case .findings, .callTree, .hangs: true
        case .swiftUI, .concurrency, .compare: false
        }
    }
}

/// App state: the result history, the open analysis, and the actions on it.
@Observable
@MainActor
final class WorkspaceModel {
    var results: [TraceResultRecord] = []
    var selectedResultID: String?
    var trace: AnalyzedTrace?
    var openRecord: TraceResultRecord?
    var section: WorkspaceSection = .findings
    var settingsTab: SettingsTab = .modules

    var isAnalyzing = false
    var progressMessage = ""
    var errorMessage: String?
    var toast: String?

    var settings: TraceLensSettings

    /// A hang or call-tree selection other views can react to.
    var selectedHangID: String?
    /// The Finding shown in the Findings detail pane. Nil (or stale) falls back to the top-ranked Finding.
    var selectedFindingID: String?

    let paths: StorePaths
    /// The Record bar's state; created once `self` is ready.
    @ObservationIgnored private(set) var recorder: RecordingModel!
    private var store: SharedResultStore?
    private var orchestrator: TraceAnalysisOrchestrator?

    init(paths: StorePaths = .default) {
        self.paths = paths
        self.settings = TraceLensSettings.load(from: paths)
        do {
            let store = try SharedResultStore(paths: paths)
            self.store = store
            self.orchestrator = TraceAnalysisOrchestrator(store: store, settings: settings.analysis)
        } catch {
            errorMessage = error.localizedDescription
        }
        recorder = RecordingModel(paths: paths, workspace: self)
    }

    // MARK: - History

    func refreshResults() async {
        guard let store else { return }
        results = (try? await store.list(limit: 200)) ?? []
    }

    func open(resultID: String) async {
        guard let store, resultID != openRecord?.resultID else { return }
        selectedResultID = resultID
        do {
            guard let digest = try await store.digest(resultID) else {
                errorMessage = "The stored analysis for \(resultID) is missing."
                return
            }
            show(digest, record: try await store.record(resultID))
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    func delete(resultID: String) async {
        try? await store?.delete(resultID)
        if openRecord?.resultID == resultID {
            trace = nil
            openRecord = nil
            selectedResultID = nil
        }
        await refreshResults()
    }

    func rename(resultID: String, to label: String) async {
        try? await store?.rename(resultID, label: label)
        if openRecord?.resultID == resultID { trace?.label = label }
        await refreshResults()
    }

    private func show(_ digest: AnalyzedTrace, record: TraceResultRecord?) {
        trace = digest
        openRecord = record
        selectedResultID = record?.resultID
        selectedHangID = nil
        selectedFindingID = FindingsPresentation.initialSelection(for: digest)
    }

    // MARK: - Import & analysis

    func importTrace(_ url: URL, label: String? = nil) async {
        await analyze(AnalysisRequest(traceURL: url, label: label, source: .imported))
    }

    /// Analyzes a finished recording, with its build's sibling dSYM attached.
    /// Links the Result to the Recording, so a `tracelens stop` waiting on it returns the same Result.
    func analyzeRecording(_ recording: ActiveRecording, using service: RecordingService) async {
        guard orchestrator != nil else {
            service.recordFailure("TraceLens could not open the Result store.", recordingID: recording.sessionID)
            return
        }
        await analyze(recording.analysisRequest) { orchestrator, progress in
            try await service.analyzeStopped(recording, with: orchestrator, progress: progress)
        }
    }

    // MARK: - Scope

    /// Re-analyzes the open trace under `scope` straight away; each Scope is stored as its own Result.
    /// Does nothing when `scope` is already the open Result's Scope or an analysis is running.
    func apply(scope: TraceScope) async {
        guard let trace, !isAnalyzing, scope != trace.scope else { return }
        await analyze(AnalysisRequest(traceURL: URL(fileURLWithPath: trace.tracePath),
                                      label: ScopedResultLabel.label(base: trace.label, scope: scope), scope: scope,
                                      source: openRecord?.source ?? .imported,
                                      metadata: openRecord?.recordingMetadata ?? RecordingMetadata()))
    }

    /// Keeps the open Run and Process and narrows to a time window, in seconds from the start of the
    /// whole trace (the same axis hang start times use). Nil leaves that end open.
    func scope(toTimeWindow startSeconds: Double?, _ endSeconds: Double?) async {
        guard var scope = trace?.scope else { return }
        scope.timeStartNs = startSeconds.map(Formatting.nanoseconds(fromSeconds:))
        scope.timeEndNs = endSeconds.map(Formatting.nanoseconds(fromSeconds:))
        if let start = scope.timeStartNs, let end = scope.timeEndNs, end <= start { return }
        await apply(scope: scope)
    }

    /// Clears the time window (keeping Run and Process) and re-analyzes the whole trace.
    func resetToWholeTrace() async {
        await scope(toTimeWindow: nil, nil)
    }

    /// Narrows the scope to one hang (with a little context either side) and re-analyzes.
    func scope(toHang hang: HangIncident) async {
        guard var scope = trace?.scope else { return }
        let padding: UInt64 = 50_000_000
        scope.timeStartNs = hang.startNs > padding ? hang.startNs - padding : 0
        scope.timeEndNs = hang.endNs + padding
        await apply(scope: scope)
    }

    func attachDSYM(_ dsym: URL) async {
        guard let trace else { return }
        await analyze(AnalysisRequest(traceURL: URL(fileURLWithPath: trace.tracePath), label: ScopedResultLabel.label(base: trace.label, scope: trace.scope),
                                      scope: trace.scope, source: openRecord?.source ?? .imported,
                                      metadata: openRecord?.recordingMetadata ?? RecordingMetadata(), dsym: dsym, force: true))
    }

    func attachRepo(_ root: URL) {
        guard let process = trace?.processName else { return }
        settings.repoRoots[process] = root.path
        saveSettings()
        showToast("Linked \(process) to \(root.lastPathComponent)")
    }

    func reanalyze() async {
        guard let trace else { return }
        await analyze(AnalysisRequest(traceURL: URL(fileURLWithPath: trace.tracePath), label: trace.label,
                                      scope: trace.scope, source: openRecord?.source ?? .imported,
                                      metadata: openRecord?.recordingMetadata ?? RecordingMetadata(), force: true))
    }

    typealias AnalysisRun = @MainActor (TraceAnalysisOrchestrator, @escaping @Sendable (AnalysisProgress) -> Void)
        async throws -> (record: TraceResultRecord?, trace: AnalyzedTrace)

    /// Analyzes `request` (or runs `run` in its place) with progress shown, then opens the Result.
    private func analyze(_ request: AnalysisRequest, run: AnalysisRun? = nil) async {
        guard let orchestrator else { return }
        isAnalyzing = true
        progressMessage = "Analyzing \(request.traceURL.lastPathComponent)…"
        errorMessage = nil
        defer { isAnalyzing = false }
        await orchestrator.update(settings: settings.analysis)
        do {
            let progress: @Sendable (AnalysisProgress) -> Void = { progress in
                Task { @MainActor [weak self] in self?.progressMessage = progress.step }
            }
            let result = if let run {
                try await run(orchestrator, progress)
            } else {
                try await orchestrator.analyzeAndStore(request, progress: progress)
            }
            show(result.trace, record: result.record)
            await refreshResults()
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    // MARK: - Exports

    var exportEngine: PromptAndExportEngine {
        guard let trace else { return PromptAndExportEngine(options: settings.export) }
        return settings.exportEngine(for: trace)
    }

    var hasRepo: Bool {
        guard let process = trace?.processName else { return false }
        return settings.repoRoots[process] != nil
    }

    func copyPrompt(for finding: RankedFinding) {
        guard let trace else { return }
        copy(exportEngine.prompt(for: finding, in: trace))
        showToast("Agent prompt copied")
    }

    func copyAIBundle(detail: ExportOptions.Detail) {
        guard let trace else { return }
        var engine = exportEngine
        engine.options.detail = detail
        copy(engine.aiBundle(for: trace))
        showToast("\(detail.rawValue.capitalized) AI report copied")
    }

    func saveExport(markdown: Bool) {
        guard let trace else { return }
        let panel = NSSavePanel()
        panel.nameFieldStringValue = markdown ? "\(trace.label)-tracelens.md" : "trace-digest.json"
        panel.allowedContentTypes = [markdown ? UTType(filenameExtension: "md") ?? .plainText : .json]
        guard panel.runModal() == .OK, let url = panel.url else { return }
        do {
            if markdown {
                try exportEngine.aiBundle(for: trace).write(to: url, atomically: true, encoding: .utf8)
            } else {
                try exportEngine.digestJSON(for: trace).write(to: url)
            }
            showToast("Saved \(url.lastPathComponent)")
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    func copy(_ text: String) {
        NSPasteboard.general.clearContents()
        NSPasteboard.general.setString(text, forType: .string)
    }

    func showToast(_ message: String) {
        toast = message
        Task { @MainActor in
            try? await Task.sleep(for: .seconds(2))
            if toast == message { toast = nil }
        }
    }

    // MARK: - Settings

    func saveSettings() {
        try? settings.save(to: paths)
    }

    func setOverride(module: String, tier: FrameTier?) async {
        settings.analysis.classification.moduleOverrides[module] = tier
        saveSettings()
        await reanalyze()
    }
}
