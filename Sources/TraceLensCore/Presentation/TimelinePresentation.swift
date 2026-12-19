import Foundation

/// One Hang or Hitch drawn on the Findings timeline strip.
public struct TimelineEvent: Sendable, Hashable, Identifiable {
    public enum Kind: Sendable, Hashable {
        case hang
        case hitch
    }

    /// The incident id ("hang-1"), as Findings link to it.
    public var id: String
    public var kind: Kind
    /// Seconds from the start of the whole trace, also for a scoped Result.
    public var startSeconds: Double
    public var durationSeconds: Double
    public var severity: IncidentSeverity
    /// "Hang", "Microhang", "Severe Hang", … or "Hitch".
    public var typeName: String

    /// Hover detail: "Hang at 5.899s · 712ms".
    public var hoverText: String {
        "\(typeName) at \(Formatting.seconds(Formatting.nanoseconds(fromSeconds: startSeconds)))s · \(Formatting.ms(durationSeconds * 1000))"
    }

    /// The Hang a click selects in the Hangs view; nil for Hitches, which have no view of their own yet.
    public var hangToOpen: HangIncident.ID? {
        kind == .hang ? id : nil
    }
}

/// The strip's time axis and the incidents on it.
public struct Timeline: Sendable, Hashable {
    /// Axis start, in seconds from trace start: 0 for the whole trace, the window start for a scoped Result.
    public var startSeconds: Double
    /// Axis end, in seconds from trace start.
    public var endSeconds: Double
    public var events: [TimelineEvent]

    public var durationSeconds: Double { max(0, endSeconds - startSeconds) }

    /// Where `seconds` (from trace start) sits on the axis, 0…1, clamped to its ends. The strip multiplies it by its width.
    public func fraction(atSeconds seconds: Double) -> Double {
        guard durationSeconds > 0 else { return 0 }
        return min(1, max(0, (seconds - startSeconds) / durationSeconds))
    }

    /// The time (seconds from trace start) at an axis fraction, clamped to the axis. The inverse of `fraction(atSeconds:)`.
    public func seconds(atFraction fraction: Double) -> Double {
        startSeconds + min(1, max(0, fraction)) * durationSeconds
    }

    /// Axis ticks at the start, midpoint and end, in seconds from trace start: "0s", "13s", "25.9s".
    public var axisLabels: [String] {
        [startSeconds, (startSeconds + endSeconds) / 2, endSeconds].map(Self.secondsLabel)
    }

    /// "5.2s", with a whole number shown without ".0" ("13s").
    public static func secondsLabel(_ seconds: Double) -> String {
        var text = Formatting.number(seconds, decimals: 1)
        if text.hasSuffix(".0") { text.removeLast(2) }
        return text + "s"
    }

    /// An event's bar as axis fractions, clipped to the axis.
    public func span(of event: TimelineEvent) -> (start: Double, width: Double) {
        let start = fraction(atSeconds: event.startSeconds)
        return (start, fraction(atSeconds: event.startSeconds + event.durationSeconds) - start)
    }
}

/// Trace → the Findings timeline strip.
public enum TimelinePresentation {
    public static func timeline(for trace: AnalyzedTrace) -> Timeline {
        let start = Double(trace.scope.timeStartNs ?? 0) / 1e9
        let hangs = trace.hangs.map { hang in
            TimelineEvent(id: hang.id, kind: .hang, startSeconds: Double(hang.startNs) / 1e9,
                          durationSeconds: hang.durationMs / 1000, severity: hang.severity, typeName: hang.hangType)
        }
        let hitches = trace.hitches.map { hitch in
            TimelineEvent(id: hitch.id, kind: .hitch, startSeconds: Double(hitch.startNs) / 1e9,
                          durationSeconds: hitch.durationMs / 1000, severity: hitch.severity, typeName: "Hitch")
        }
        return Timeline(startSeconds: start, endSeconds: start + trace.metrics.durationSeconds, events: hangs + hitches)
    }
}

extension TimelinePresentation {
    /// The events a Finding links to that are drawn on this timeline.
    public static func linkedEventIDs(for finding: RankedFinding, in timeline: Timeline) -> Set<TimelineEvent.ID> {
        Set(timeline.events.map(\.id)).intersection(finding.linkedIncidentIDs)
    }

    /// The bars drawn at full strength; the rest are dimmed. With no Finding selected, every bar is.
    public static func highlightedEventIDs(for finding: RankedFinding?, in timeline: Timeline) -> Set<TimelineEvent.ID> {
        guard let finding else { return Set(timeline.events.map(\.id)) }
        return linkedEventIDs(for: finding, in: timeline)
    }
}
