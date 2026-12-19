/// A Caveat shown as a small chip beside the Verdict: a short title, with the full message in a popover.
public struct CaveatChip: Sendable, Hashable, Identifiable {
    /// What the chip's icon depicts; the app maps each kind to a symbol.
    public enum Icon: Sendable, Hashable {
        case simulator
        case unsymbolicated
        case missingTrack
        case unsupportedTemplate
        case notAnalyzed
        case info
    }

    public var title: String
    public var icon: Icon
    public var tone: SeverityTone
    /// The full explanation, shown in the chip's popover.
    public var message: String
    /// True when attaching a dSYM can lift this Caveat (missing app symbols).
    public var offersAttachDSYM: Bool

    public var id: String { message }

    public init(banner: AnalysisBanner) {
        message = banner.message
        offersAttachDSYM = banner.kind == .unsymbolicated
        switch banner.kind {
        case .unsymbolicated:
            (title, icon, tone) = ("Unsymbolicated", .unsymbolicated, .warning)
        case .missingTrack:
            (title, icon, tone) = (Self.missingTrackTitle(banner.message), .missingTrack, .warning)
        case .unsupportedTemplate:
            (title, icon, tone) = ("Unsupported template", .unsupportedTemplate, .severe)
        case .info:
            (title, icon) = Self.infoTitleAndIcon(banner.message)
            tone = .info
        }
    }

    /// The Caveat chips for a trace's banners, in the order analysis produced them.
    public static func chips(for banners: [AnalysisBanner]) -> [CaveatChip] {
        banners.map(CaveatChip.init(banner:))
    }

    // Stored digests carry only the banner kind and message, so `.info` and `.missingTrack` Caveats are told
    // apart by the opening words the analysis writes (TraceAnalysisOrchestrator).

    /// "No Time Profiler track: …" → "No Time Profiler"; "No Hangs track: …" → "No Hangs track".
    private static func missingTrackTitle(_ message: String) -> String {
        if message.hasPrefix("No Time Profiler") { return "No Time Profiler" }
        if message.hasPrefix("No Hangs track") { return "No Hangs track" }
        return "Missing track"
    }

    private static func infoTitleAndIcon(_ message: String) -> (String, Icon) {
        if message.hasPrefix("Recorded on a simulator") { return ("Simulator", .simulator) }
        if message.hasPrefix("Not analyzed yet") { return ("Not analyzed yet", .notAnalyzed) }
        if message.hasPrefix("Most system frames are unsymbolicated") { return ("System symbols missing", .unsymbolicated) }
        return ("Note", .info)
    }
}
