import Foundation

/// What the Hangs view shows.
public enum HangsContent: Sendable, Hashable {
    /// The trace recorded neither a Hangs nor a Hitches track.
    case noHangsTrack
    /// Hangs were recorded, but none fell in this Scope.
    case noHangs
    /// One row per Hang or Hitch, in time order. Never empty.
    case rows([HangRow])
}

/// One row of the Hangs list.
public struct HangRow: Sendable, Hashable, Identifiable {
    public var id: String
    /// Seconds from trace start, e.g. "5.899s".
    public var start: String
    public var duration: String
    /// "Hang", "Microhang", "Severe Hang", … or "Hitch".
    public var type: String
    public var severity: IncidentSeverity
    /// e.g. "Busy · 92% CPU", "Blocked"; "–" for Hitches.
    public var mainThread: String
    public var cause: String
}

/// Trace → the Hangs list/detail.
public enum HangsPresentation {
    public static func content(for trace: AnalyzedTrace) -> HangsContent {
        let hangs = trace.hangs.map { hang in
            (hang.startNs, HangRow(id: hang.id, start: start(hang.startNs), duration: Formatting.ms(hang.durationMs),
                                   type: hang.hangType, severity: hang.severity, mainThread: mainThread(hang),
                                   cause: hang.headline))
        }
        let hitches = trace.hitches.map { hitch in
            (hitch.startNs, HangRow(id: hitch.id, start: start(hitch.startNs), duration: Formatting.ms(hitch.durationMs),
                                    type: "Hitch", severity: hitch.severity, mainThread: "–", cause: hitch.headline))
        }
        if hangs.isEmpty && hitches.isEmpty {
            let recorded = trace.capabilities.hasHangs || trace.capabilities.hasHitches
            return recorded ? .noHangs : .noHangsTrack
        }
        return .rows((hangs + hitches).sorted { $0.0 < $1.0 }.map(\.1))
    }

    private static func start(_ ns: UInt64) -> String {
        "\(Formatting.number(Double(ns) / 1e9, decimals: 3))s"
    }

    private static func mainThread(_ hang: HangIncident) -> String {
        let cpu = hang.mainThreadCPUPercent.map { " · \(Int($0.rounded()))% CPU" } ?? ""
        return hang.kind.rawValue.capitalized + cpu
    }
}

extension HangsPresentation {
    /// The row the detail pane shows: the stored selection if it is listed, else the first row, so it is never empty.
    public static func selection(_ selectedID: HangRow.ID?, in rows: [HangRow]) -> HangRow.ID? {
        if let selectedID, rows.contains(where: { $0.id == selectedID }) { return selectedID }
        return rows.first?.id
    }
}
