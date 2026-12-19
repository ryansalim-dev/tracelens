import Foundation

/// Settings that affect analysis results.
public struct AnalysisSettings: Sendable, Codable, Hashable {
    public var classification = ClassificationSettings()
    public var thresholds = HealthThresholds()
    /// `--function minimum-sample:N` for the process call tree; keeps huge traces manageable.
    public var minimumSamples = 2
    /// How many hangs get an unflattened per-window profile.
    public var maxHangsToProfile = 12

    public init() {}
}

public struct AnalysisRequest: Sendable {
    public var traceURL: URL
    public var label: String?
    public var scope: TraceScope?
    public var source: TraceSource
    /// The Flow, Target, Preset and build stored with the Result.
    public var metadata: RecordingMetadata
    public var dsym: URL?
    /// Re-analyze even if a result with the same cache key exists.
    public var force: Bool

    public init(traceURL: URL, label: String? = nil, scope: TraceScope? = nil, source: TraceSource = .imported,
                metadata: RecordingMetadata = RecordingMetadata(), dsym: URL? = nil, force: Bool = false) {
        self.traceURL = traceURL
        self.metadata = metadata
        self.label = label
        self.scope = scope
        self.source = source
        self.dsym = dsym
        self.force = force
    }
}

public struct AnalysisProgress: Sendable {
    public var step: String
    public var fraction: Double
}

/// Runs the whole pipeline: discovery → extraction → classification → heuristics → verdict → store.
public actor TraceAnalysisOrchestrator {
    public let extractor: TraceExtractor
    public let store: SharedResultStore?
    public var settings: AnalysisSettings

    public init(extractor: TraceExtractor = XCTrace27Extractor(), store: SharedResultStore?, settings: AnalysisSettings = .init()) {
        self.extractor = extractor
        self.store = store
        self.settings = settings
    }

    public func update(settings: AnalysisSettings) {
        self.settings = settings
    }

    /// Analyzes a trace and saves the result. Returns the stored record and the analysis.
    public func analyzeAndStore(
        _ request: AnalysisRequest,
        progress: (@Sendable (AnalysisProgress) -> Void)? = nil
    ) async throws -> (record: TraceResultRecord?, trace: AnalyzedTrace) {
        var symbolicated = false
        var analyzed = try await analyze(traceURL: request.traceURL, label: request.label, scope: request.scope, progress: progress)
        // Symbolicate only when app frames are actually missing names: running
        // `xctrace symbolicate` on a trace whose app frames are already named (local
        // simulator builds) leaves them as raw addresses in Xcode 27.2.
        if let dsym = request.dsym, let store, analyzed.metrics.appFrameSymbolicationRatio < 0.85 {
            progress?(AnalysisProgress(step: "Symbolicating with dSYM", fraction: 0.05))
            let copy = try await SymbolicationService(extractor: extractor, paths: store.paths).symbolicate(trace: request.traceURL, dsym: dsym)
            let retried = try await analyze(traceURL: copy, originalURL: request.traceURL, label: request.label, scope: request.scope, progress: progress)
            if retried.metrics.appFrameSymbolicationRatio > analyzed.metrics.appFrameSymbolicationRatio {
                analyzed = retried
                symbolicated = true
            }
        }
        guard let store else { return (nil, analyzed) }
        let key = SharedResultStore.cacheKey(traceURL: request.traceURL, scope: analyzed.scope, symbolicated: symbolicated)
        if !request.force, let existing = try await store.record(cacheKey: key), let digest = try await store.digest(existing.resultID) {
            return (existing, digest)
        }
        let record = try await store.save(analyzed, source: request.source, cacheKey: key, metadata: request.metadata)
        progress?(AnalysisProgress(step: "Saved \(record.resultID)", fraction: 1))
        return (record, analyzed)
    }

    /// Analyzes without saving.
    public func analyze(
        traceURL: URL,
        originalURL: URL? = nil,
        label: String? = nil,
        scope requestedScope: TraceScope? = nil,
        progress: (@Sendable (AnalysisProgress) -> Void)? = nil
    ) async throws -> AnalyzedTrace {
        guard FileManager.default.fileExists(atPath: traceURL.path) else { throw TraceExtractionError.notATrace(traceURL.path) }
        let settings = self.settings
        let extractor = self.extractor
        progress?(AnalysisProgress(step: "Reading table of contents", fraction: 0.1))

        // Stage 1: discovery.
        async let runsTask = extractor.runs(trace: traceURL)
        async let infoTask = extractor.runInfo(trace: traceURL)
        let runs = try await runsTask
        let infos = (try? await infoTask) ?? []
        let runNumber = requestedScope?.runNumber ?? runs.last?.number ?? 1
        let info = infos.first { $0.runNumber == runNumber }
        let (toc, rawTOC) = try await extractor.tableOfContents(trace: traceURL, run: runNumber)
        let capabilities = toc.capabilities

        let processTitles = (try? await extractor.tracks(trace: traceURL, run: runNumber, type: "Process")) ?? []
        let processes = processTitles.map(ProcessTrack.init)
        let process = Self.pickProcess(processes, requested: requestedScope?.processTitle, info: info)
        var scope = requestedScope ?? TraceScope(runNumber: runNumber)
        scope.runNumber = runNumber
        scope.processTitle = process?.title

        let windowStart = scope.timeStartNs
        let windowDuration: UInt64? = {
            guard let end = scope.timeEndNs else { return nil }
            return end > (windowStart ?? 0) ? end - (windowStart ?? 0) : nil
        }()

        var banners: [AnalysisBanner] = []
        if !capabilities.hasTimeProfiler && !capabilities.hasHangs {
            banners.append(AnalysisBanner(kind: .unsupportedTemplate, message: "This trace has no Time Profiler or Hangs data, which TraceLens v1 analyzes. The raw table of contents is shown instead."))
        } else {
            if !capabilities.hasTimeProfiler {
                banners.append(AnalysisBanner(kind: .missingTrack, message: "No Time Profiler track: hangs are listed but without call stacks or CPU hotspots."))
            }
            if !capabilities.hasHangs {
                banners.append(AnalysisBanner(kind: .missingTrack, message: "No Hangs track: record with the Hangs instrument to detect hangs."))
            }
        }
        if !capabilities.unsupportedTracks.isEmpty {
            banners.append(AnalysisBanner(kind: .info, message: "Not analyzed yet: \(capabilities.unsupportedTracks.joined(separator: ", "))."))
        }

        // Stage 2: extraction (in parallel).
        progress?(AnalysisProgress(step: "Extracting call tree and hangs", fraction: 0.3))
        async let treeTask: CallTreeNode? = {
            guard capabilities.hasTimeProfiler, let process else { return nil }
            var functions: [String] = []
            if settings.minimumSamples > 1 { functions.append("minimum-sample:\(settings.minimumSamples)") }
            return try await extractor.callTree(trace: traceURL, query: CallTreeQuery(
                track: process.title, run: runNumber, timeStartNs: windowStart, durationNs: windowDuration, functions: functions))
        }()
        async let imagesTask: [BinaryImage] = {
            guard capabilities.hasTimeProfiler else { return [] }
            return (try? await extractor.binaryImages(trace: traceURL, run: runNumber)) ?? []
        }()
        async let triageTask: TriageReport? = {
            guard capabilities.hasHangs, capabilities.hasTimeProfiler, let process else { return nil }
            return try? await extractor.triageHangs(trace: traceURL, run: runNumber, process: process)
        }()
        async let hangListTask: [HangListRow] = {
            guard capabilities.hasHangs else { return [] }
            return (try? await extractor.hangList(trace: traceURL, run: runNumber)) ?? []
        }()

        let rawTree = try await treeTask
        let images = await imagesTask
        let triage = await triageTask
        let hangList = await hangListTask

        // Stage 3: classification.
        progress?(AnalysisProgress(step: "Classifying frames", fraction: 0.55))
        let mainExecutable = Self.mainExecutableName(info: info, process: process, images: images)
        let classifier = FrameClassifier(settings: settings.classification, mainExecutableName: mainExecutable, binaryImages: images)
        let appModules = Set([mainExecutable].compactMap { $0 } + images.map(\.name).filter { classifier.tier(module: $0, symbol: $0) == .app })
        let (tree, symbolication) = await LargeStack.run { () -> (CallTreeNode?, SymbolicationStats) in
            let tree = rawTree.map { classifier.classify($0) }
            return (tree, tree.map { SymbolicationStats.compute($0, appModules: appModules) } ?? SymbolicationStats())
        }

        // Hang rows: prefer triage (has CPU + syscalls); fall back to the Hangs list.
        var hangRows: [TriageReport.Hang] = triage?.hangs ?? []
        if hangRows.isEmpty {
            hangRows = hangList
                .filter { process == nil || $0.process == process!.title || $0.process.hasPrefix(process!.name + " (") }
                .enumerated()
                .map { TriageReport.Hang(number: $0.offset + 1, startNs: $0.element.startNs, durationMs: $0.element.durationMs,
                                         hangType: $0.element.hangType, mainThreadAvgCPUPercent: nil, profile: nil, systemCalls: []) }
        }
        if scope.hasTimeWindow {
            let start = scope.timeStartNs ?? 0
            let end = scope.timeEndNs ?? .max
            hangRows = hangRows.filter { $0.startNs < end && $0.startNs + UInt64($0.durationMs * 1e6) > start }
        }
        hangRows.sort { $0.durationMs > $1.durationMs }

        // Per-hang windows: unflattened main-thread profile and, for blocked hangs, system calls.
        progress?(AnalysisProgress(step: "Profiling hang windows", fraction: 0.65))
        let mainThreadTrack: String? = {
            guard let process, let main = tree?.mainThreadNode else { return nil }
            return "\(process.title)/\(main.symbolName)"
        }()
        let evidence = await Self.collectHangEvidence(
            rows: hangRows, limit: settings.maxHangsToProfile, extractor: extractor, trace: traceURL, run: runNumber,
            mainThreadTrack: mainThreadTrack, hasSystemCalls: capabilities.hasSystemCalls, classifier: classifier)

        // Metrics.
        let duration: Double = {
            if let windowDuration { return Double(windowDuration) / 1e9 }
            if let start = windowStart, let total = info?.durationSeconds { return max(0, total - Double(start) / 1e9) }
            return info?.durationSeconds ?? triage?.traceDurationSeconds ?? 0
        }()
        let mainMs = tree?.mainThreadNode?.totalTimeMs ?? 0
        var metrics = TraceMetrics(
            durationSeconds: duration,
            totalSampledMs: tree?.totalTimeMs ?? 0,
            mainThreadSampledMs: mainMs,
            mainThreadCPUPercent: duration > 0 ? min(100, mainMs / (duration * 1000) * 100) : 0,
            hangCount: hangRows.count,
            totalHangMs: hangRows.reduce(0) { $0 + $1.durationMs },
            worstHangMs: hangRows.map(\.durationMs).max() ?? 0,
            appFrameSymbolicationRatio: symbolication.appRatio,
            overallSymbolicationRatio: symbolication.overallRatio)

        // Stage 4: heuristics and verdict.
        progress?(AnalysisProgress(step: "Ranking findings", fraction: 0.85))
        let heuristicsInput = HeuristicsInput(processTree: tree, hangEvidence: evidence, metrics: metrics, label: label ?? "")
        let output = await LargeStack.run { HeuristicsEngine().run(heuristicsInput) }
        metrics.hitchCount = 0
        let verdict = HealthVerdictCalculator(thresholds: settings.thresholds).verdict(metrics: metrics, capabilities: capabilities)

        if tree != nil, symbolication.appRatio < 0.85 {
            let names = symbolication.unsymbolicatedBinaries.sorted().joined(separator: ", ")
            banners.insert(AnalysisBanner(kind: .unsymbolicated, message: "\(Formatting.percent((1 - symbolication.appRatio) * 100)) of app frames are unsymbolicated\(names.isEmpty ? "" : " (\(names))"). Attach a matching dSYM to see function names."), at: 0)
        }
        if tree != nil, symbolication.overallRatio < 0.5 {
            banners.append(AnalysisBanner(kind: .info, message: "Most system frames are unsymbolicated (\(Formatting.percent((1 - symbolication.overallRatio) * 100)) of samples). On the simulator this happens when the SwiftUI instrument is recorded with Time Profiler, and can also happen on a newly created simulator. Findings rely on app frames only."))
        }
        if info?.isSimulator == true {
            banners.append(AnalysisBanner(kind: .info, message: "Recorded on a simulator: timings run on Mac hardware and Animation Hitches are unavailable. Confirm on a device before shipping."))
        }

        let resolvedLabel = label ?? info?.runName ?? runs.first { $0.number == runNumber }?.name ?? (originalURL ?? traceURL).deletingPathExtension().lastPathComponent
        return AnalyzedTrace(
            tracePath: (originalURL ?? traceURL).path, label: resolvedLabel, runs: runs, processes: processes, scope: scope,
            capabilities: capabilities, metrics: metrics, verdict: verdict, findings: output.findings, hangs: output.hangs,
            hitches: [], callTree: tree, hotspots: output.hotspots, banners: banners, rawTOC: rawTOC, binaryImages: images)
    }

    // MARK: - Helpers

    static func pickProcess(_ processes: [ProcessTrack], requested: String?, info: TraceRunInfo?) -> ProcessTrack? {
        if let requested, let match = processes.first(where: { $0.title == requested || $0.name == requested }) { return match }
        if let pid = info?.targetProcessPID, let match = processes.first(where: { $0.pid == pid }) { return match }
        if let name = info?.targetProcessName, let match = processes.first(where: { $0.name == name }) { return match }
        return processes.first
    }

    static func mainExecutableName(info: TraceRunInfo?, process: ProcessTrack?, images: [BinaryImage]) -> String? {
        if let path = info?.targetProcessPath, path.hasSuffix(".app") {
            let appName = ((path as NSString).lastPathComponent as NSString).deletingPathExtension
            if let image = images.first(where: { $0.path.hasPrefix(path + "/") && !$0.path.contains("/Frameworks/") && !$0.path.contains("/PlugIns/") }) {
                return image.name
            }
            return appName
        }
        return process?.name
    }

    static func collectHangEvidence(
        rows: [TriageReport.Hang], limit: Int, extractor: TraceExtractor, trace: URL, run: Int,
        mainThreadTrack: String?, hasSystemCalls: Bool, classifier: FrameClassifier
    ) async -> [HangEvidence] {
        guard let mainThreadTrack else { return rows.map { HangEvidence(row: $0, profile: nil, systemCallProfile: nil) } }
        return await withTaskGroup(of: (Int, HangEvidence).self) { group in
            for (index, row) in rows.enumerated() {
                group.addTask {
                    guard index < limit else { return (index, HangEvidence(row: row, profile: nil, systemCallProfile: nil)) }
                    let duration = UInt64(row.durationMs * 1_000_000)
                    let isBlocked = (row.mainThreadAvgCPUPercent ?? 100) < 60
                    var profile: CallTreeNode?
                    if !isBlocked || row.profile != nil {
                        profile = try? await extractor.callTree(trace: trace, query: CallTreeQuery(
                            track: mainThreadTrack, run: run, timeStartNs: row.startNs, durationNs: duration))
                    }
                    var sys: CallTreeNode?
                    if isBlocked && hasSystemCalls {
                        sys = try? await extractor.callTree(trace: trace, query: CallTreeQuery(
                            track: mainThreadTrack, detail: "Profile: System Calls", run: run, timeStartNs: row.startNs, durationNs: duration))
                    }
                    let rawProfile = profile, rawSys = sys
                    let (classifiedProfile, classifiedSys) = await LargeStack.run { (rawProfile.map(classifier.classify), rawSys.map(classifier.classify)) }
                    return (index, HangEvidence(row: row, profile: classifiedProfile, systemCallProfile: classifiedSys))
                }
            }
            var results: [(Int, HangEvidence)] = []
            for await item in group { results.append(item) }
            return results.sorted { $0.0 < $1.0 }.map(\.1)
        }
    }
}
