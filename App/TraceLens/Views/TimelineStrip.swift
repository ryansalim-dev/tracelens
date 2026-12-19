import SwiftUI
import TraceLensCore

/// Every Hang and Hitch on the trace's time axis, coloured by severity, Hangs taller than Hitches.
/// Bars linked to the selected Finding are drawn at full strength and the rest dimmed.
/// Positions come from `Timeline.fraction(atSeconds:)`; `Timeline.seconds(atFraction:)` maps a point back to a time.
/// Dragging across the track draws a live selection and, on release, scopes to it; a click on a Hang opens it.
/// Both come from one gesture (`Timeline.release`), so a drag that starts on a Hang bar never also opens it.
struct TimelineStrip: View {
    let timeline: Timeline
    let highlighted: Set<TimelineEvent.ID>
    /// Called with the Hang a click opens.
    let openHang: (HangIncident.ID) -> Void
    /// Called on release with the dragged time window, in seconds from the whole-trace start.
    let scopeTo: (ClosedRange<Double>) -> Void

    @State private var hovered: TimelineEvent?
    @State private var selection: TimelineSelection?

    static let trackHeight: CGFloat = 44
    private static let hangHeight: CGFloat = trackHeight - Spacing.m
    private static let hitchHeight: CGFloat = (trackHeight - Spacing.m) / 2
    private static let minBarWidth: CGFloat = 3

    var body: some View {
        VStack(alignment: .leading, spacing: Spacing.xs) {
            HStack(spacing: Spacing.s) {
                Text("TIMELINE").font(Typography.sectionLabel).foregroundStyle(.secondary)
                Spacer(minLength: Spacing.s)
                if let selection {
                    Text(selection.window == nil ? "Drag wider to scope" : "Scope to \(selection.label)")
                        .font(Typography.caption.monospacedDigit())
                        .foregroundStyle(.primary)
                } else if let hovered {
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
            .font(Typography.footnote.monospacedDigit())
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
                if let selection {
                    selectionOverlay(selection, width: geometry.size.width)
                }
            }
            .contentShape(.rect)
            .gesture(
                DragGesture(minimumDistance: 0)
                    .onChanged { drag in
                        let width = geometry.size.width
                        guard width > 0, Self.moved(drag) >= Timeline.clickTolerancePoints else { return }
                        selection = timeline.selection(fromFraction: drag.startLocation.x / width,
                                                       toFraction: drag.location.x / width)
                    }
                    .onEnded { drag in
                        selection = nil
                        let width = geometry.size.width
                        guard width > 0 else { return }
                        switch timeline.release(fromFraction: drag.startLocation.x / width, toFraction: drag.location.x / width,
                                                movedPoints: Self.moved(drag), minimumBarFraction: Self.minBarWidth / width) {
                        case .openHang(let hang): openHang(hang)
                        case .scope(let window): scopeTo(window)
                        case .nothing: break
                        }
                    }
            )
        }
        .frame(height: Self.trackHeight)
        #if DEBUG
        .onAppear {
            if let drag = DebugSnapshots.presentedTimelineDrag {
                selection = timeline.selection(fromFraction: drag.lowerBound, toFraction: drag.upperBound)
            }
        }
        #endif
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
            .help(event.hoverText)
            .offset(x: x)
            .accessibilityElement()
            .accessibilityLabel(event.hoverText)
            .accessibilityAddTraits(event.hangToOpen != nil ? .isButton : [])
            .accessibilityAction { if let hang = event.hangToOpen { openHang(hang) } }
    }

    private static func moved(_ drag: DragGesture.Value) -> Double {
        hypot(drag.translation.width, drag.translation.height)
    }

    private func selectionOverlay(_ selection: TimelineSelection, width: CGFloat) -> some View {
        RoundedRectangle(cornerRadius: Radius.badge)
            .fill(Color.accentColor.opacity(0.18))
            .strokeBorder(Color.accentColor, lineWidth: 1.5)
            .frame(width: max(1, width * (selection.endFraction - selection.startFraction)), height: Self.trackHeight)
            .offset(x: width * selection.startFraction)
            .allowsHitTesting(false)
            .accessibilityLabel("Selected \(selection.label)")
    }

    private var legend: some View {
        HStack(spacing: Spacing.sm) {
            legendItem("Hang", height: 10)
            legendItem("Hitch", height: 5)
        }
        .font(Typography.caption)
        .foregroundStyle(.secondary)
    }

    private func legendItem(_ title: String, height: CGFloat) -> some View {
        HStack(spacing: Spacing.xs) {
            RoundedRectangle(cornerRadius: Radius.bar).fill(.secondary).frame(width: 4, height: height)
            Text(title)
        }
    }
}
