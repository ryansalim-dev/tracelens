import Testing
import TraceLensCore

@Suite("Scope chip: the toolbar's one-line Scope")
struct ScopeChipTests {
    @Test func wholeTraceChipNamesRunAndProcessAndHasNoTimeWindow() async throws {
        let trace = try await Fixtures.analyzed()
        let chip = ScopeChip(scope: trace.scope, trace: trace)
        #expect(chip.label == "Run 1 · HitchyCart · Whole trace")
        #expect(!chip.hasTimeWindow)
    }
}

extension ScopeChipTests {
    @Test func timeWindowShowsAsSecondsRangeAndOffersReset() async throws {
        let trace = try await Fixtures.analyzed()
        var scope = trace.scope
        scope.timeStartNs = 5_200_000_000
        scope.timeEndNs = 9_049_000_000
        let chip = ScopeChip(scope: scope, trace: trace)
        #expect(chip.label == "Run 1 · HitchyCart · 5.2–9.0s")
        #expect(chip.hasTimeWindow)
    }
}

extension ScopeChipTests {
    @Test func openEndedWindowsReadFromStartOrToEnd() async throws {
        let trace = try await Fixtures.analyzed()
        #expect(ScopeChip(scope: TraceScope(runNumber: 1, timeEndNs: 3_000_000_000), trace: trace).label == "Run 1 · 0.0–3.0s")
        let fromOnly = ScopeChip(scope: TraceScope(runNumber: 2, timeStartNs: 12_340_000_000), trace: trace)
        #expect(fromOnly.label == "Run 2 · 12.3s–end")
        #expect(fromOnly.hasTimeWindow)
    }
}

@Suite("Scope: the stored Result label for a Scope")
struct ScopedResultLabelTests {
    @Test func timeWindowAppendsSecondsSuffixReplacingAnyEarlierOne() {
        let window = TraceScope(runNumber: 1, timeStartNs: 5_849_000_000, timeEndNs: 6_661_000_000)
        #expect(ScopedResultLabel.label(base: "Checkout Flow", scope: window) == "Checkout Flow [5.8–6.7s]")
        #expect(ScopedResultLabel.label(base: "Checkout Flow [1.000–2.000s]", scope: window) == "Checkout Flow [5.8–6.7s]")
    }

    @Test func wholeTraceDropsTheSuffix() {
        #expect(ScopedResultLabel.label(base: "Checkout Flow [1.000–2.000s]", scope: TraceScope()) == "Checkout Flow")
        #expect(ScopedResultLabel.label(base: "Checkout Flow", scope: TraceScope()) == "Checkout Flow")
    }
}

extension ScopedResultLabelTests {
    /// The chip and the stored label show a window the same way, so History and the toolbar agree.
    @Test func chipAndStoredLabelShowTheSameWindow() async throws {
        let trace = try await Fixtures.analyzed()
        let scope = TraceScope(runNumber: 1, timeStartNs: 5_249_500_000, timeEndNs: 9_049_000_000)
        #expect(ScopeChip(scope: scope, trace: trace).label.hasSuffix("5.2–9.0s"))
        #expect(ScopedResultLabel.label(base: "Checkout", scope: scope) == "Checkout [5.2–9.0s]")
    }

    @Test func openEndedWindowIsStoredLikeTheChipShowsIt() {
        let fromOnly = TraceScope(runNumber: 1, timeStartNs: 12_340_000_000)
        #expect(ScopedResultLabel.label(base: "Checkout", scope: fromOnly) == "Checkout [12.3s–end]")
        #expect(ScopedResultLabel.window(TraceScope()) == nil)
    }

    @Test func suffixIsStrippedFromCurrentAndOlderLabels() {
        #expect(ScopedResultLabel.withoutSuffix("Checkout [12.3s–end]") == "Checkout")
        #expect(ScopedResultLabel.withoutSuffix("Checkout [12.340–ends]") == "Checkout")
        #expect(ScopedResultLabel.withoutSuffix("Checkout [5.849–6.661s]") == "Checkout")
        #expect(ScopedResultLabel.withoutSuffix("Checkout [beta]") == "Checkout [beta]")
        #expect(ScopedResultLabel.withoutSuffix("Checkout") == "Checkout")
    }
}

/// The Scope popover's time fields re-analyze when an edit is committed (Return or leaving the field),
/// but only when the edit changes the window.
@Suite("Scope: editing the time window")
struct ScopeTimeWindowEditTests {
    private let process = TraceScope(runNumber: 2, processTitle: "HitchyCart (1)")

    @Test func fieldsShowTheWindowInTheSecondsFormat() {
        #expect(ScopeTimeWindowEdit.fieldText(5_200_000_000) == "5.200")
        #expect(ScopeTimeWindowEdit.fieldText(nil) == "")
    }

    @Test func aChangedWindowKeepsRunAndProcess() {
        #expect(ScopeTimeWindowEdit.scope(start: "5.2", end: "9", applyingTo: process)
                == TraceScope(runNumber: 2, processTitle: "HitchyCart (1)", timeStartNs: 5_200_000_000, timeEndNs: 9_000_000_000))
    }

    @Test func leavingAFieldWithoutChangingItDoesNotReanalyze() {
        let windowed = TraceScope(runNumber: 1, timeStartNs: 5_200_000_000, timeEndNs: 9_000_000_000)
        #expect(ScopeTimeWindowEdit.scope(start: "5.200", end: "9.000", applyingTo: windowed) == nil)
        #expect(ScopeTimeWindowEdit.scope(start: "", end: "", applyingTo: process) == nil)
    }

    @Test func clearingBothFieldsGoesBackToTheWholeTrace() {
        let windowed = TraceScope(runNumber: 1, timeStartNs: 5_200_000_000, timeEndNs: 9_000_000_000)
        #expect(ScopeTimeWindowEdit.scope(start: "", end: " ", applyingTo: windowed) == TraceScope(runNumber: 1))
    }

    @Test func anEmptyOrBackwardsWindowOrUnreadableTextIsIgnored() {
        #expect(ScopeTimeWindowEdit.scope(start: "9", end: "5.2", applyingTo: process) == nil)
        #expect(ScopeTimeWindowEdit.scope(start: "5", end: "5", applyingTo: process) == nil)
        #expect(ScopeTimeWindowEdit.scope(start: "soon", end: "9", applyingTo: process) == nil)
    }
}
