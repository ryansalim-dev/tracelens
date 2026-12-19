import Foundation

/// One tile in the Findings overview band.
public struct MetricTile: Sendable, Hashable, Identifiable {
    public enum Kind: Sendable, Hashable {
        case mainThread
        case hangs
        case findings
        /// The one deliberate tile for Pillars that aren't analyzed yet.
        case comingSoon
    }

    public var kind: Kind
    public var title: String
    public var value: String
    public var detail: String
    /// False when the trace didn't record the track the tile measures (value is "–").
    public var isAvailable: Bool
    /// Pillars folded into a `.comingSoon` tile; empty otherwise.
    public var comingSoonPillars: [AnalysisPillar]

    public var id: Kind { kind }
}

/// Trace → the metric tiles of the Findings overview band.
public enum MetricTiles {
    /// Pillars nothing analyzes yet. They fold into one "Coming soon" tile even when the trace recorded them.
    public static let comingSoonPillars: [AnalysisPillar] = [.swiftUI, .swiftConcurrency]

    public static func tiles(for trace: AnalyzedTrace) -> [MetricTile] {
        [mainThreadTile(trace), hangsTile(trace), findingsTile(trace), comingSoonTile()]
    }

    private static func mainThreadTile(_ trace: AnalyzedTrace) -> MetricTile {
        let m = trace.metrics
        guard trace.capabilities.hasTimeProfiler else { return unrecorded(.mainThread, title: "Main Thread") }
        return MetricTile(kind: .mainThread, title: "Main Thread", value: Formatting.percent(m.mainThreadCPUPercent),
                          detail: "\(Formatting.ms(m.mainThreadSampledMs)) busy", isAvailable: true, comingSoonPillars: [])
    }

    private static func hangsTile(_ trace: AnalyzedTrace) -> MetricTile {
        let m = trace.metrics
        guard trace.capabilities.hasHangs else { return unrecorded(.hangs, title: "Hangs") }
        let detail = m.hangCount > 0
            ? "worst \(Formatting.ms(m.worstHangMs)) · total \(Formatting.ms(m.totalHangMs))"
            : "none recorded"
        return MetricTile(kind: .hangs, title: "Hangs", value: "\(m.hangCount)", detail: detail,
                          isAvailable: true, comingSoonPillars: [])
    }

    private static func findingsTile(_ trace: AnalyzedTrace) -> MetricTile {
        let severe = trace.findings.filter { $0.severity >= .severe }.count
        return MetricTile(kind: .findings, title: "Findings", value: "\(trace.findings.count)",
                          detail: "\(severe) severe or worse", isAvailable: true, comingSoonPillars: [])
    }

    private static func comingSoonTile() -> MetricTile {
        MetricTile(kind: .comingSoon, title: "More Pillars",
                   value: comingSoonPillars.map(\.displayName).joined(separator: " & "),
                   detail: "arrive in a later milestone", isAvailable: false, comingSoonPillars: comingSoonPillars)
    }

    private static func unrecorded(_ kind: MetricTile.Kind, title: String) -> MetricTile {
        MetricTile(kind: kind, title: title, value: "–", detail: "not recorded", isAvailable: false, comingSoonPillars: [])
    }
}

/// What the Findings list area shows below the overview band.
public enum FindingsContent: Sendable, Hashable {
    /// No Pillar the app can analyze was recorded: show the trace's raw table of contents.
    case rawTOC(String)
    /// Analyzed, but nothing above the noise floor.
    case noFindings
    /// Ranked rows, best first. Never empty.
    case findings([FindingRow])
}

/// One row of the compact ranked Findings list.
public struct FindingRow: Sendable, Hashable, Identifiable {
    public var id: String
    public var rank: Int
    public var ruleID: String
    public var severity: IncidentSeverity
    public var title: String
    /// "<impacted time> · <Pillar>"
    public var subtitle: String
}

/// Trace → what the Findings triage split shows.
public enum FindingsPresentation {
    public static func content(for trace: AnalyzedTrace) -> FindingsContent {
        let analyzed = trace.capabilities.analyzedPillars.filter { !MetricTiles.comingSoonPillars.contains($0) }
        if analyzed.isEmpty { return .rawTOC(trace.rawTOC) }
        if trace.findings.isEmpty { return .noFindings }
        return .findings(trace.findings.enumerated().map { index, finding in
            FindingRow(id: finding.id, rank: index + 1, ruleID: finding.ruleID, severity: finding.severity,
                       title: finding.title,
                       subtitle: "\(Formatting.ms(finding.impactedTimeMs)) · \(finding.pillar.displayName)")
        })
    }
}

extension FindingsPresentation {
    /// The Hang "Scope to hang" re-analyzes: the longest Hang linked to the Finding, or nil (no action shown).
    public static func scopeHang(for finding: RankedFinding, in trace: AnalyzedTrace) -> HangIncident? {
        trace.hangs.filter { finding.linkedIncidentIDs.contains($0.id) }.max { $0.durationMs < $1.durationMs }
    }

    /// Help for the "Scope to Hang" button: which Hang it scopes to.
    public static func scopeHangHelp(for hang: HangIncident) -> String {
        "Re-analyze only the window around the linked Hang at \(Formatting.seconds(hang.startNs))s"
    }

    /// The Finding selected when a Result opens: the top-ranked one, so the detail pane is never empty.
    public static func initialSelection(for trace: AnalyzedTrace) -> RankedFinding.ID? {
        trace.findings.first?.id
    }
}
