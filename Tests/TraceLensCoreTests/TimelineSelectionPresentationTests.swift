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
        let whole = Timeline(startSeconds: 0, endSeconds: 25.9, events: [])
        #expect(whole.selection(fromFraction: 0.2, toFraction: 0.35).label == "5.2–9.1s")
    }
}
