import SwiftUI
import TraceLensCore

/// Every Hang and Hitch on the trace's time axis, coloured by severity, Hangs taller than Hitches.
/// Bars linked to the selected Finding are drawn at full strength and the rest dimmed.
/// Positions come from `Timeline.fraction(atSeconds:)`; `Timeline.seconds(atFraction:)` maps a point back to a time.
struct TimelineStrip: View {
    let timeline: Timeline
    let highlighted: Set<TimelineEvent.ID>
    /// Called with the Hang a click opens.
    let openHang: (HangIncident.ID) -> Void

    @State private var hovered: TimelineEvent?

    static let trackHeight: CGFloat = 44
    private static let hangHeight: CGFloat = trackHeight - Spacing.m
    private static let hitchHeight: CGFloat = (trackHeight - Spacing.m) / 2
    private static let minBarWidth: CGFloat = 3

    var body: some View {
        VStack(alignment: .leading, spacing: Spacing.xs) {
            HStack(spacing: Spacing.s) {
                Text("TIMELINE").font(Typography.sectionLabel).foregroundStyle(.secondary)
                Spacer(minLength: Spacing.s)
                if let hovered {
                    Text(hovered.hoverText)
                        .font(Typography.caption.monospacedDigit())
                        .foregroundStyle(.primary)
                } else {
                    legend
                }
            }
            track
            HStack {
                ForEach(Array(timeline.axisLabels.enumerated()), id: \.offset) { index, label in
                    if index > 0 { Spacer(minLength: 0) }
                    Text(label)
                }
            }
            .font(.caption2.monospacedDigit())
            .foregroundStyle(.tertiary)
        }
    }

    private var track: some View {
        GeometryReader { geometry in
            ZStack(alignment: .bottomLeading) {
                RoundedRectangle(cornerRadius: Radius.badge + 2)
                    .fill(.quaternary.opacity(0.5))
                ForEach(timeline.events) { event in
                    bar(for: event, width: geometry.size.width)
                }
            }
        }
        .frame(height: Self.trackHeight)
        .accessibilityElement(children: .contain)
        .accessibilityLabel("Timeline of Hangs and Hitches")
    }

    private func bar(for event: TimelineEvent, width: CGFloat) -> some View {
        let span = timeline.span(of: event)
        let barWidth = max(Self.minBarWidth, width * span.width)
        let x = min(width * span.start, max(0, width - barWidth))
        let isHighlighted = highlighted.contains(event.id)
        return RoundedRectangle(cornerRadius: Radius.badge - 1)
            .fill(event.severity.color)
            .opacity(isHighlighted ? 1 : 0.25)
            .frame(width: barWidth, height: event.kind == .hang ? Self.hangHeight : Self.hitchHeight)
            .padding(.bottom, Spacing.m / 2)
            .contentShape(.rect)
            .onHover { inside in
                if inside { hovered = event } else if hovered == event { hovered = nil }
            }
            .onTapGesture { if let hang = event.hangToOpen { openHang(hang) } }
            .help(event.hoverText)
            .offset(x: x)
            .accessibilityElement()
            .accessibilityLabel(event.hoverText)
            .accessibilityAddTraits(event.hangToOpen != nil ? .isButton : [])
    }

    private var legend: some View {
        HStack(spacing: Spacing.s + 2) {
            legendItem("Hang", height: 10)
            legendItem("Hitch", height: 5)
        }
        .font(Typography.caption)
        .foregroundStyle(.secondary)
    }

    private func legendItem(_ title: String, height: CGFloat) -> some View {
        HStack(spacing: Spacing.xs) {
            RoundedRectangle(cornerRadius: 1).fill(.secondary).frame(width: 4, height: height)
            Text(title)
        }
    }
}
