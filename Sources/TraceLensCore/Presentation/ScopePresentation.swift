import Foundation

/// The toolbar's Scope chip: the open Result's Scope in one line, e.g. "Run 1 · HitchyCart · 5.2–9.0s".
public struct ScopeChip: Equatable, Sendable {
    public let label: String
    /// A time window is set, so the chip offers × to go back to the whole trace.
    public let hasTimeWindow: Bool

    public init(scope: TraceScope, trace: AnalyzedTrace) {
        var parts = ["Run \(scope.runNumber)"]
        if let process = scope.processTitle { parts.append(ProcessTrack(title: process).name) }
        parts.append(ScopedResultLabel.window(scope) ?? "Whole trace")
        label = parts.joined(separator: " · ")
        hasTimeWindow = scope.hasTimeWindow
    }
}

/// The label a scoped re-analysis is stored under: the base label plus a `" [<window>]"` suffix when a time
/// window is set. Results History strips the same suffix to group a Scope with its whole trace.
public enum ScopedResultLabel {
    public static func label(base: String, scope: TraceScope) -> String {
        let base = withoutSuffix(base)
        guard let window = window(scope) else { return base }
        return "\(base) [\(window)]"
    }

    /// A Scope's time window as the chip, the stored label and Results History show it: "5.2–9.0s",
    /// "0.0–3.0s" with no start, "12.3s–end" with no end; nil for the whole trace.
    public static func window(_ scope: TraceScope) -> String? {
        guard scope.hasTimeWindow else { return nil }
        let start = Formatting.seconds(scope.timeStartNs ?? 0, decimals: 1)
        guard let endNs = scope.timeEndNs else { return "\(start)s–end" }
        return "\(start)–\(Formatting.seconds(endNs, decimals: 1))s"
    }

    /// The label without its scope suffix, in the current format or the older `" [5.2–ends]"` one.
    public static func withoutSuffix(_ label: String) -> String {
        guard label.hasSuffix("]"), let bracket = label.range(of: " [", options: .backwards) else { return label }
        let suffix = label[bracket.upperBound...].dropLast()
        guard suffix.first?.isNumber == true, suffix.hasSuffix("s") || suffix.hasSuffix("s–end") else { return label }
        return String(label[..<bracket.lowerBound])
    }
}

/// The Scope popover's time fields: what they show, and the Scope a committed edit (Return or leaving the
/// field) re-analyzes to.
public enum ScopeTimeWindowEdit {
    /// A window bound as its field shows it: "5.200", or empty for no bound.
    public static func fieldText(_ ns: UInt64?) -> String {
        ns.map { Formatting.seconds($0) } ?? ""
    }

    /// `scope` with the typed window, keeping its Run and Process. Nil when the edit changes nothing, or the
    /// window is unreadable, empty or backwards, so leaving a field untouched never starts a re-analysis.
    /// Empty fields mean no bound; both empty is the whole trace.
    public static func scope(start: String, end: String, applyingTo scope: TraceScope) -> TraceScope? {
        guard let start = bound(start), let end = bound(end) else { return nil }
        if let startNs = start, let endNs = end, endNs <= startNs { return nil }
        var edited = scope
        edited.timeStartNs = start
        edited.timeEndNs = end
        return edited == scope ? nil : edited
    }

    /// Nil for unreadable text, `.some(nil)` for an empty field.
    private static func bound(_ text: String) -> UInt64?? {
        if text.trimmingCharacters(in: .whitespaces).isEmpty { return .some(nil) }
        return Formatting.nanoseconds(parsingSeconds: text).map { .some($0) }
    }
}
