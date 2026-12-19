import Foundation

// MARK: - Enumerations

public enum AnalysisPillar: String, Sendable, Codable, CaseIterable, Hashable {
    case timeProfiler
    case hangsAndHitches
    case swiftUI
    case swiftConcurrency

    public var displayName: String {
        switch self {
        case .timeProfiler: "Time Profiler"
        case .hangsAndHitches: "Hangs & Hitches"
        case .swiftUI: "SwiftUI"
        case .swiftConcurrency: "Swift Concurrency"
        }
    }
}

public enum IncidentSeverity: Int, Sendable, Codable, Comparable, CaseIterable, Hashable {
    case info = 0
    case warning = 1
    case severe = 2
    case critical = 3

    public static func < (lhs: Self, rhs: Self) -> Bool { lhs.rawValue < rhs.rawValue }

    public var displayName: String {
        switch self {
        case .info: "Info"
        case .warning: "Warning"
        case .severe: "Severe"
        case .critical: "Critical"
        }
    }
}

/// The 3-tier classification of a stack frame, plus unsymbolicated frames.
public enum FrameTier: String, Sendable, Codable, CaseIterable, Hashable {
    case app
    case thirdParty
    case system
    case unsymbolicated

    public var displayName: String {
        switch self {
        case .app: "App"
        case .thirdParty: "3rd-Party"
        case .system: "System"
        case .unsymbolicated: "Unsymbolicated"
        }
    }
}

public enum HealthLevel: Int, Sendable, Codable, Comparable, Hashable {
    case healthy = 0
    case needsAttention = 1
    case critical = 2

    public static func < (lhs: Self, rhs: Self) -> Bool { lhs.rawValue < rhs.rawValue }

    public var displayName: String {
        switch self {
        case .healthy: "Healthy"
        case .needsAttention: "Needs Attention"
        case .critical: "Critical"
        }
    }
}

// MARK: - Source & frames

public struct SourceLocation: Sendable, Codable, Hashable {
    public var path: String
    public var line: Int

    public init(path: String, line: Int) {
        self.path = path
        self.line = line
    }

    public var fileName: String { (path as NSString).lastPathComponent }
}

/// One node of a call tree. Times are in milliseconds of sampled weight.
public struct CallTreeNode: Sendable, Codable, Hashable, Identifiable {
    public var id: String
    public var symbolName: String
    public var rawSymbolKey: String
    public var moduleName: String
    public var tier: FrameTier
    public var categories: [String]
    public var totalTimeMs: Double
    public var totalPercent: Double
    public var selfTimeMs: Double
    public var selfPercent: Double
    public var sourceLocation: SourceLocation?
    public var threadName: String?
    public var isInlined: Bool
    public var isOnHeaviestPath: Bool
    public var children: [CallTreeNode]

    public init(
        id: String,
        symbolName: String,
        rawSymbolKey: String? = nil,
        moduleName: String,
        tier: FrameTier,
        categories: [String] = [],
        totalTimeMs: Double,
        totalPercent: Double,
        selfTimeMs: Double,
        selfPercent: Double,
        sourceLocation: SourceLocation? = nil,
        threadName: String? = nil,
        isInlined: Bool = false,
        isOnHeaviestPath: Bool = false,
        children: [CallTreeNode] = []
    ) {
        self.id = id
        self.symbolName = symbolName
        self.rawSymbolKey = rawSymbolKey ?? SymbolNormalizer.key(for: symbolName)
        self.moduleName = moduleName
        self.tier = tier
        self.categories = categories
        self.totalTimeMs = totalTimeMs
        self.totalPercent = totalPercent
        self.selfTimeMs = selfTimeMs
        self.selfPercent = selfPercent
        self.sourceLocation = sourceLocation
        self.threadName = threadName
        self.isInlined = isInlined
        self.isOnHeaviestPath = isOnHeaviestPath
        self.children = children
    }

    /// A copy without children, for use inside stacks and prompts.
    public var leaf: CallTreeNode {
        var copy = self
        copy.children = []
        return copy
    }
}

/// An aggregated "inverted" hotspot: self time summed by symbol across the whole tree.
public struct Hotspot: Sendable, Codable, Hashable, Identifiable {
    public var id: String { rawSymbolKey + "|" + moduleName }
    public var symbolName: String
    public var rawSymbolKey: String
    public var moduleName: String
    public var tier: FrameTier
    public var selfTimeMs: Double
    public var selfPercent: Double
    public var mainThreadSelfTimeMs: Double
    /// The nearest app frame that calls into this symbol most often (for system hotspots).
    public var topAppCaller: CallTreeNode?
    public var sourceLocation: SourceLocation?

    public init(
        symbolName: String, rawSymbolKey: String, moduleName: String, tier: FrameTier,
        selfTimeMs: Double, selfPercent: Double, mainThreadSelfTimeMs: Double,
        topAppCaller: CallTreeNode?, sourceLocation: SourceLocation?
    ) {
        self.symbolName = symbolName
        self.rawSymbolKey = rawSymbolKey
        self.moduleName = moduleName
        self.tier = tier
        self.selfTimeMs = selfTimeMs
        self.selfPercent = selfPercent
        self.mainThreadSelfTimeMs = mainThreadSelfTimeMs
        self.topAppCaller = topAppCaller
        self.sourceLocation = sourceLocation
    }
}

// MARK: - Incidents

public enum HangKind: String, Sendable, Codable, Hashable {
    /// Main thread was mostly running on CPU.
    case busy
    /// Main thread was mostly waiting (lock, semaphore, I/O, IPC).
    case blocked
    case mixed
}

public struct HangIncident: Sendable, Codable, Hashable, Identifiable {
    public var id: String
    public var startNs: UInt64
    public var durationMs: Double
    /// The Instruments tier: "Hang", "Microhang", "Severe Hang", "Brief Unresponsiveness", ...
    public var hangType: String
    public var severity: IncidentSeverity
    public var kind: HangKind
    public var mainThreadCPUPercent: Double?
    public var headline: String
    public var triggerAppFrame: CallTreeNode?
    public var heaviestStack: [CallTreeNode]
    /// Longest blocking system calls during the hang, e.g. "semaphore_wait_trap 682.31 ms".
    public var blockingCalls: [BlockingCall]
    public var detectedCategories: [String]

    public init(
        id: String, startNs: UInt64, durationMs: Double, hangType: String, severity: IncidentSeverity,
        kind: HangKind, mainThreadCPUPercent: Double?, headline: String, triggerAppFrame: CallTreeNode?,
        heaviestStack: [CallTreeNode], blockingCalls: [BlockingCall], detectedCategories: [String]
    ) {
        self.id = id
        self.startNs = startNs
        self.durationMs = durationMs
        self.hangType = hangType
        self.severity = severity
        self.kind = kind
        self.mainThreadCPUPercent = mainThreadCPUPercent
        self.headline = headline
        self.triggerAppFrame = triggerAppFrame
        self.heaviestStack = heaviestStack
        self.blockingCalls = blockingCalls
        self.detectedCategories = detectedCategories
    }

    public var endNs: UInt64 { startNs + UInt64(durationMs * 1_000_000) }
}

public struct BlockingCall: Sendable, Codable, Hashable {
    public var name: String
    public var count: Int
    public var totalMs: Double
    public var maxMs: Double

    public init(name: String, count: Int, totalMs: Double, maxMs: Double) {
        self.name = name
        self.count = count
        self.totalMs = totalMs
        self.maxMs = maxMs
    }
}

public struct HitchIncident: Sendable, Codable, Hashable, Identifiable {
    public var id: String
    public var startNs: UInt64
    public var durationMs: Double
    public var severity: IncidentSeverity
    public var headline: String
    public var triggerAppFrame: CallTreeNode?
    public var heaviestStack: [CallTreeNode]
    public var detectedCategories: [String]

    public init(
        id: String, startNs: UInt64, durationMs: Double, severity: IncidentSeverity, headline: String,
        triggerAppFrame: CallTreeNode?, heaviestStack: [CallTreeNode], detectedCategories: [String]
    ) {
        self.id = id
        self.startNs = startNs
        self.durationMs = durationMs
        self.severity = severity
        self.headline = headline
        self.triggerAppFrame = triggerAppFrame
        self.heaviestStack = heaviestStack
        self.detectedCategories = detectedCategories
    }
}

// MARK: - Findings

public struct RankedFinding: Sendable, Codable, Identifiable, Hashable {
    public let id: String
    public let ruleID: String
    public let pillar: AnalysisPillar
    public let severity: IncidentSeverity
    public let impactScore: Double
    public let title: String
    public let impactSummary: String
    public let impactedTimeMs: Double
    public let occurrenceCount: Int
    public let explanation: String
    public let recommendation: String
    public let triggerAppFrame: CallTreeNode?
    public let representativeStacks: [[CallTreeNode]]
    public let sourceSearchTerms: [String]
    public let linkedIncidentIDs: [String]

    public init(
        id: String, ruleID: String, pillar: AnalysisPillar, severity: IncidentSeverity, impactScore: Double,
        title: String, impactSummary: String, impactedTimeMs: Double, occurrenceCount: Int,
        explanation: String, recommendation: String, triggerAppFrame: CallTreeNode?,
        representativeStacks: [[CallTreeNode]], sourceSearchTerms: [String], linkedIncidentIDs: [String]
    ) {
        self.id = id
        self.ruleID = ruleID
        self.pillar = pillar
        self.severity = severity
        self.impactScore = impactScore
        self.title = title
        self.impactSummary = impactSummary
        self.impactedTimeMs = impactedTimeMs
        self.occurrenceCount = occurrenceCount
        self.explanation = explanation
        self.recommendation = recommendation
        self.triggerAppFrame = triggerAppFrame
        self.representativeStacks = representativeStacks
        self.sourceSearchTerms = sourceSearchTerms
        self.linkedIncidentIDs = linkedIncidentIDs
    }
}

// MARK: - Trace structure

public struct TraceRun: Sendable, Codable, Hashable, Identifiable {
    public var number: Int
    public var name: String
    public var id: Int { number }

    public init(number: Int, name: String) {
        self.number = number
        self.name = name
    }
}

public struct TraceCapabilities: Sendable, Codable, Hashable {
    public var hasTimeProfiler = false
    public var hasHangs = false
    public var hasHitches = false
    public var hasSwiftUI = false
    public var hasSwiftConcurrency = false
    public var hasSystemCalls = false
    /// Instrument tracks TraceLens does not analyze yet (shown as a raw TOC preview).
    public var unsupportedTracks: [String] = []
    /// Every instrument track title found in the TOC.
    public var instrumentTracks: [String] = []

    public init() {}

    public var analyzedPillars: [AnalysisPillar] {
        var pillars: [AnalysisPillar] = []
        if hasTimeProfiler { pillars.append(.timeProfiler) }
        if hasHangs || hasHitches { pillars.append(.hangsAndHitches) }
        if hasSwiftUI { pillars.append(.swiftUI) }
        if hasSwiftConcurrency { pillars.append(.swiftConcurrency) }
        return pillars
    }
}

public struct ProcessTrack: Sendable, Codable, Hashable, Identifiable {
    /// Full track title, e.g. "HitchyCart (26798)".
    public var title: String
    public var name: String
    public var pid: Int?
    public var id: String { title }

    public init(title: String) {
        self.title = title
        if let open = title.lastIndex(of: "("), title.hasSuffix(")"),
           let pid = Int(title[title.index(after: open)..<title.index(before: title.endIndex)]) {
            self.name = String(title[..<open]).trimmingCharacters(in: .whitespaces)
            self.pid = pid
        } else {
            self.name = title
            self.pid = nil
        }
    }
}

/// What part of the trace an analysis covers.
public struct TraceScope: Sendable, Codable, Hashable {
    public var runNumber: Int
    public var processTitle: String?
    public var timeStartNs: UInt64?
    public var timeEndNs: UInt64?

    public init(runNumber: Int = 1, processTitle: String? = nil, timeStartNs: UInt64? = nil, timeEndNs: UInt64? = nil) {
        self.runNumber = runNumber
        self.processTitle = processTitle
        self.timeStartNs = timeStartNs
        self.timeEndNs = timeEndNs
    }

    public var hasTimeWindow: Bool { timeStartNs != nil || timeEndNs != nil }
}

public struct BinaryImage: Sendable, Codable, Hashable {
    public var name: String
    public var uuid: String
    public var path: String
    public var arch: String?

    public init(name: String, uuid: String, path: String, arch: String? = nil) {
        self.name = name
        self.uuid = uuid
        self.path = path
        self.arch = arch
    }
}

// MARK: - Verdict

public struct VerdictReason: Sendable, Codable, Hashable {
    public var metric: String
    public var level: HealthLevel
    public var message: String

    public init(metric: String, level: HealthLevel, message: String) {
        self.metric = metric
        self.level = level
        self.message = message
    }
}

public struct HealthVerdict: Sendable, Codable, Hashable {
    public var level: HealthLevel
    public var reasons: [VerdictReason]

    public init(level: HealthLevel, reasons: [VerdictReason]) {
        self.level = level
        self.reasons = reasons
    }

    /// The plain-English reason string shown next to the verdict.
    public var summary: String {
        let relevant = reasons.filter { $0.level == level }
        if relevant.isEmpty { return "All measured metrics are within healthy thresholds." }
        return relevant.map(\.message).joined(separator: " ")
    }
}

public struct TraceMetrics: Sendable, Codable, Hashable {
    public var durationSeconds: Double
    public var totalSampledMs: Double
    public var mainThreadSampledMs: Double
    /// Main-thread active CPU as a share of the analyzed duration (0–100).
    public var mainThreadCPUPercent: Double
    public var hangCount: Int
    public var totalHangMs: Double
    public var worstHangMs: Double
    public var hitchCount: Int
    public var totalHitchMs: Double
    public var appFrameSymbolicationRatio: Double
    public var overallSymbolicationRatio: Double

    public init(
        durationSeconds: Double = 0, totalSampledMs: Double = 0, mainThreadSampledMs: Double = 0,
        mainThreadCPUPercent: Double = 0, hangCount: Int = 0, totalHangMs: Double = 0, worstHangMs: Double = 0,
        hitchCount: Int = 0, totalHitchMs: Double = 0, appFrameSymbolicationRatio: Double = 1,
        overallSymbolicationRatio: Double = 1
    ) {
        self.durationSeconds = durationSeconds
        self.totalSampledMs = totalSampledMs
        self.mainThreadSampledMs = mainThreadSampledMs
        self.mainThreadCPUPercent = mainThreadCPUPercent
        self.hangCount = hangCount
        self.totalHangMs = totalHangMs
        self.worstHangMs = worstHangMs
        self.hitchCount = hitchCount
        self.totalHitchMs = totalHitchMs
        self.appFrameSymbolicationRatio = appFrameSymbolicationRatio
        self.overallSymbolicationRatio = overallSymbolicationRatio
    }

    public var hangsPerMinute: Double { durationSeconds > 0 ? Double(hangCount) / (durationSeconds / 60) : 0 }
    public var hitchMsPerSecond: Double { durationSeconds > 0 ? totalHitchMs / durationSeconds : 0 }
}

// MARK: - Analysis output

public struct AnalysisBanner: Sendable, Codable, Hashable, Identifiable {
    public enum Kind: String, Sendable, Codable, Hashable {
        case unsymbolicated
        case missingTrack
        case unsupportedTemplate
        case info
    }

    public var kind: Kind
    public var message: String
    public var id: String { kind.rawValue + message }

    public init(kind: Kind, message: String) {
        self.kind = kind
        self.message = message
    }
}

/// Everything TraceLens derived from one trace for one scope. Stored as a compressed digest.
public struct AnalyzedTrace: Sendable, Codable, Hashable {
    public static let schemaVersion = "1.0"

    public var schemaVersion: String = AnalyzedTrace.schemaVersion
    public var tracePath: String
    public var label: String
    public var runs: [TraceRun]
    public var processes: [ProcessTrack]
    public var scope: TraceScope
    public var capabilities: TraceCapabilities
    public var metrics: TraceMetrics
    public var verdict: HealthVerdict
    public var findings: [RankedFinding]
    public var hangs: [HangIncident]
    public var hitches: [HitchIncident]
    /// Top-down call tree for the target process: root is the process, children are threads.
    public var callTree: CallTreeNode?
    public var hotspots: [Hotspot]
    public var banners: [AnalysisBanner]
    public var rawTOC: String
    public var binaryImages: [BinaryImage]
    public var analyzedAt: Date

    public init(
        tracePath: String, label: String, runs: [TraceRun], processes: [ProcessTrack], scope: TraceScope,
        capabilities: TraceCapabilities, metrics: TraceMetrics, verdict: HealthVerdict, findings: [RankedFinding],
        hangs: [HangIncident], hitches: [HitchIncident], callTree: CallTreeNode?, hotspots: [Hotspot],
        banners: [AnalysisBanner], rawTOC: String, binaryImages: [BinaryImage], analyzedAt: Date = Date()
    ) {
        self.tracePath = tracePath
        self.label = label
        self.runs = runs
        self.processes = processes
        self.scope = scope
        self.capabilities = capabilities
        self.metrics = metrics
        self.verdict = verdict
        self.findings = findings
        self.hangs = hangs
        self.hitches = hitches
        self.callTree = callTree
        self.hotspots = hotspots
        self.banners = banners
        self.rawTOC = rawTOC
        self.binaryImages = binaryImages
        self.analyzedAt = analyzedAt
    }
}

public enum TraceSource: Sendable, Codable, Hashable {
    case recorded(buildID: String)
    case imported
}

/// The row stored in results.sqlite for each analyzed trace.
public struct TraceResultRecord: Sendable, Codable, Hashable, Identifiable {
    public var resultID: String
    public var label: String
    public var createdAt: Date
    public var tracePath: String
    public var source: TraceSource
    public var scope: TraceScope
    public var capabilities: TraceCapabilities
    public var symbolicationRatio: Double
    public var healthLevel: HealthLevel
    public var verdictSummary: String
    public var hangCount: Int
    public var worstHangMs: Double
    public var findingCount: Int
    public var topFindingTitles: [String]
    public var processName: String?
    public var durationSeconds: Double
    // What was recorded. Optional so Results stored before these fields existed still
    // decode; imported traces leave them nil.
    /// The Flow label the Recording was started with (unaffected by renaming the Result).
    public var flowLabel: String?
    /// The Target's Build id.
    public var buildID: String?
    public var preset: RecordingPreset?
    /// The build configuration, e.g. "Debug" or "Release".
    public var buildConfiguration: String?
    /// Identifies the recorded app binary (its Mach-O UUID, or a content hash).
    public var binaryID: String?

    public var id: String { resultID }

    /// What this Result was recorded with, for re-analyses that create a new Result.
    public var recordingMetadata: RecordingMetadata {
        RecordingMetadata(flowLabel: flowLabel, buildID: buildID, preset: preset,
                          buildConfiguration: buildConfiguration, binaryID: binaryID)
    }

    public init(
        resultID: String, label: String, createdAt: Date, tracePath: String, source: TraceSource,
        scope: TraceScope, capabilities: TraceCapabilities, symbolicationRatio: Double, healthLevel: HealthLevel,
        verdictSummary: String, hangCount: Int, worstHangMs: Double, findingCount: Int,
        topFindingTitles: [String], processName: String?, durationSeconds: Double,
        metadata: RecordingMetadata = RecordingMetadata()
    ) {
        self.resultID = resultID
        self.label = label
        self.createdAt = createdAt
        self.tracePath = tracePath
        self.source = source
        self.scope = scope
        self.capabilities = capabilities
        self.symbolicationRatio = symbolicationRatio
        self.healthLevel = healthLevel
        self.verdictSummary = verdictSummary
        self.hangCount = hangCount
        self.worstHangMs = worstHangMs
        self.findingCount = findingCount
        self.topFindingTitles = topFindingTitles
        self.processName = processName
        self.durationSeconds = durationSeconds
        self.flowLabel = metadata.flowLabel
        self.buildID = metadata.buildID
        self.preset = metadata.preset
        self.buildConfiguration = metadata.buildConfiguration
        self.binaryID = metadata.binaryID
    }
}

/// What a Recording captured: its Flow, Target, Preset and build. Every field is
/// optional because imported traces don't know them.
public struct RecordingMetadata: Sendable, Codable, Hashable {
    public var flowLabel: String?
    public var buildID: String?
    public var preset: RecordingPreset?
    public var buildConfiguration: String?
    public var binaryID: String?

    public init(flowLabel: String? = nil, buildID: String? = nil, preset: RecordingPreset? = nil,
                buildConfiguration: String? = nil, binaryID: String? = nil) {
        self.flowLabel = flowLabel
        self.buildID = buildID
        self.preset = preset
        self.buildConfiguration = buildConfiguration
        self.binaryID = binaryID
    }
}
