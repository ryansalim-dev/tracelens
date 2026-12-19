import Foundation

/// The toolbar's Scope chip: the open Result's Scope in one line, e.g. "Run 1 · HitchyCart · 5.2–9.0s".
public struct ScopeChip: Equatable, Sendable {
    public let label: String
    /// A time window is set, so the chip offers × to go back to the whole trace.
    public let hasTimeWindow: Bool

    public init(scope: TraceScope, trace: AnalyzedTrace) {
        var parts = ["Run \(scope.runNumber)"]
        if let process = scope.processTitle { parts.append(ProcessTrack(title: process).name) }
        parts.append(scope.hasTimeWindow ? Self.window(scope) : "Whole trace")
        label = parts.joined(separator: " · ")
        hasTimeWindow = scope.hasTimeWindow
    }

    private static func window(_ scope: TraceScope) -> String {
        let start = Formatting.number(Double(scope.timeStartNs ?? 0) / 1e9)
        guard let endNs = scope.timeEndNs else { return "\(start)s–end" }
        return "\(start)–\(Formatting.number(Double(endNs) / 1e9))s"
    }
}

/// The label a scoped re-analysis is stored under: the base label plus a `" [<start>–<end>s]"` suffix
/// when a time window is set. Results History strips the same suffix to group a Scope with its whole trace.
public enum ScopedResultLabel {
    public static func label(base: String, scope: TraceScope) -> String {
        let base = withoutSuffix(base)
        guard scope.hasTimeWindow else { return base }
        let start = scope.timeStartNs.map(seconds) ?? "0"
        let end = scope.timeEndNs.map(seconds) ?? "end"
        return "\(base) [\(start)–\(end)s]"
    }

    /// The label without its scope suffix.
    public static func withoutSuffix(_ label: String) -> String {
        if let bracket = label.range(of: " [", options: .backwards), label.hasSuffix("s]") {
            return String(label[..<bracket.lowerBound])
        }
        return label
    }

    private static func seconds(_ ns: UInt64) -> String {
        Formatting.number(Double(ns) / 1e9, decimals: 3)
    }
}
