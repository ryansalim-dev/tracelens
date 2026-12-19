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
        return TimelineSelection(startFraction: low, endFraction: high, window: isWideEnough ? window : nil,
                                 label: "\(Formatting.number(window.lowerBound))–\(Formatting.number(window.upperBound))s")
    }
}
