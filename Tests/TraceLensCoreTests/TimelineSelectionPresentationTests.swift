import Testing
@testable import TraceLensCore

@Suite("Findings overview: drag on the timeline to set the Scope")
struct TimelineSelectionPresentationTests {
    /// Axis 2–6 s (a scoped Result), so seconds are measured from the whole-trace start.
    private let timeline = Timeline(startSeconds: 2, endSeconds: 6, events: [])

    @Test func draggingRightToLeftGivesTheSameWindowAsLeftToRight() {
        let selection = timeline.selection(fromFraction: 0.75, toFraction: 0.25)
        #expect(selection.startFraction == 0.25)
        #expect(selection.endFraction == 0.75)
        #expect(selection.window == 3...5)
    }

    @Test func draggingPastEitherEndOfTheStripStopsAtTheAxis() {
        let selection = timeline.selection(fromFraction: -0.2, toFraction: 1.4)
        #expect(selection.startFraction == 0)
        #expect(selection.endFraction == 1)
        #expect(selection.window == 2...6)
    }

    /// 1% of a 4 s axis is 40 ms, under the 50 ms minimum: the overlay still draws, but release doesn't re-analyze.
    @Test func aSliverNarrowerThanTheMinimumWindowDoesNotScope() {
        let sliver = timeline.selection(fromFraction: 0.50, toFraction: 0.51)
        #expect(sliver.endFraction > sliver.startFraction)
        #expect(sliver.window == nil)
        #expect(timeline.selection(fromFraction: 0.50, toFraction: 0.52).window != nil)
    }

    /// Read while dragging, in the Scope chip's range format.
    @Test func theLiveSelectionIsLabelledWithItsRangeLikeTheScopeChip() {
        let whole = Timeline(startSeconds: 0, endSeconds: 20, events: [])
        #expect(whole.selection(fromFraction: 0.2, toFraction: 0.35).label == "4.0–7.0s")
        let scope = TraceScope(runNumber: 1, timeStartNs: 4_000_000_000, timeEndNs: 7_000_000_000)
        #expect(ScopedResultLabel.window(scope) == "4.0–7.0s")
    }
}

/// One press-and-release on the strip either opens the Hang under it (a click) or scopes to the dragged range,
/// never both, so a drag that starts on a Hang bar doesn't also open that Hang.
@Suite("Timeline: click or drag")
struct TimelineReleaseTests {
    private let timeline = Timeline(startSeconds: 0, endSeconds: 10, events: [
        TimelineEvent(id: "hang-1", kind: .hang, startSeconds: 2, durationSeconds: 0.5, severity: .severe, typeName: "Hang"),
        TimelineEvent(id: "hitch-1", kind: .hitch, startSeconds: 7, durationSeconds: 0.05, severity: .warning, typeName: "Hitch"),
        TimelineEvent(id: "hang-2", kind: .hang, startSeconds: 5, durationSeconds: 0.001, severity: .warning, typeName: "Microhang"),
    ])

    @Test func clickOnAHangBarOpensThatHang() {
        #expect(timeline.release(fromFraction: 0.22, toFraction: 0.22, movedPoints: 1, minimumBarFraction: 0.003) == .openHang("hang-1"))
    }

    @Test func clickOnAHitchOrEmptyTrackDoesNothing() {
        #expect(timeline.release(fromFraction: 0.701, toFraction: 0.701, movedPoints: 0, minimumBarFraction: 0.003) == .nothing)
        #expect(timeline.release(fromFraction: 0.9, toFraction: 0.9, movedPoints: 0, minimumBarFraction: 0.003) == .nothing)
    }

    @Test func dragThatStartsOnAHangBarScopesAndDoesNotOpenIt() {
        #expect(timeline.release(fromFraction: 0.25, toFraction: 0.5, movedPoints: 120, minimumBarFraction: 0.003) == .scope(2.5...5))
    }

    @Test func dragNarrowerThanTheMinimumWindowDoesNothing() {
        #expect(timeline.release(fromFraction: 0.22, toFraction: 0.223, movedPoints: Timeline.clickTolerancePoints,
                                 minimumBarFraction: 0.003) == .nothing)
    }

    /// A bar narrower than the strip's minimum bar width is drawn at that width, and can be clicked across it.
    @Test func aSliverHangIsClickableAcrossItsDrawnWidth() {
        #expect(timeline.release(fromFraction: 0.505, toFraction: 0.505, movedPoints: 0, minimumBarFraction: 0.01) == .openHang("hang-2"))
        #expect(timeline.release(fromFraction: 0.505, toFraction: 0.505, movedPoints: 0, minimumBarFraction: 0.001) == .nothing)
    }
}
