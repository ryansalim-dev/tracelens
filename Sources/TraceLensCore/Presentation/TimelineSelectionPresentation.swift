import Foundation

/// A range dragged on the timeline strip: what the live overlay draws and the time window a release scopes to.
public struct TimelineSelection: Sendable, Hashable {
    /// The overlay's left edge as an axis fraction, 0…1.
    public var startFraction: Double
    /// The overlay's right edge as an axis fraction, 0…1.
    public var endFraction: Double
    /// The time window (seconds from whole-trace start) a release scopes to; nil when it is narrower than
    /// `minimumWindowSeconds`, so a stray drag doesn't start a re-analysis.
    public var window: ClosedRange<Double>?

    /// The range in the Scope chip's format, "5.2–9.1s", shown while dragging.
    public var label: String

    /// The narrowest window a drag scopes to.
    public static let minimumWindowSeconds = 0.05
}

extension Timeline {
    /// The selection between where a drag began and where it is now, as axis fractions in either order.
    public func selection(fromFraction start: Double, toFraction end: Double) -> TimelineSelection {
        let low = min(1, max(0, min(start, end)))
        let high = min(1, max(0, max(start, end)))
        let window = seconds(atFraction: low)...seconds(atFraction: high)
        let isWideEnough = window.upperBound - window.lowerBound >= TimelineSelection.minimumWindowSeconds
        let scope = TraceScope(timeStartNs: Formatting.nanoseconds(fromSeconds: window.lowerBound),
                               timeEndNs: Formatting.nanoseconds(fromSeconds: window.upperBound))
        return TimelineSelection(startFraction: low, endFraction: high, window: isWideEnough ? window : nil,
                                 label: ScopedResultLabel.window(scope) ?? "")
    }
}

/// What releasing the pointer on the strip does: open the Hang under a click, scope to a dragged range, or nothing.
public enum TimelineRelease: Sendable, Hashable {
    case openHang(HangIncident.ID)
    case scope(ClosedRange<Double>)
    case nothing
}

extension Timeline {
    /// A press that moves less than this, in points, is a click; anything further is a drag.
    public static let clickTolerancePoints = 4.0

    /// One press-and-release: a click opens the Hang under it, a drag scopes to its range (if wide enough).
    /// Never both, so a drag that starts on a Hang bar doesn't also open it.
    /// `minimumBarFraction` is the strip's minimum bar width as an axis fraction, so slivers are clickable as drawn.
    public func release(fromFraction start: Double, toFraction end: Double, movedPoints: Double,
                        minimumBarFraction: Double) -> TimelineRelease {
        if movedPoints < Self.clickTolerancePoints {
            return hangToOpen(atFraction: start, minimumBarFraction: minimumBarFraction).map { .openHang($0) } ?? .nothing
        }
        return selection(fromFraction: start, toFraction: end).window.map { .scope($0) } ?? .nothing
    }

    /// The Hang whose bar, as drawn, covers an axis fraction; the topmost (last drawn) when bars overlap.
    func hangToOpen(atFraction fraction: Double, minimumBarFraction: Double) -> HangIncident.ID? {
        events.reversed().first { event in
            guard event.hangToOpen != nil else { return false }
            let span = span(of: event)
            let width = max(minimumBarFraction, span.width)
            let left = min(span.start, max(0, 1 - width))
            return (left...(left + width)).contains(fraction)
        }?.hangToOpen
    }
}
