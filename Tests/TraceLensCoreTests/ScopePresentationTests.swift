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
        #expect(ScopedResultLabel.label(base: "Checkout Flow", scope: window) == "Checkout Flow [5.849–6.661s]")
        #expect(ScopedResultLabel.label(base: "Checkout Flow [1.000–2.000s]", scope: window) == "Checkout Flow [5.849–6.661s]")
    }

    @Test func wholeTraceDropsTheSuffix() {
        #expect(ScopedResultLabel.label(base: "Checkout Flow [1.000–2.000s]", scope: TraceScope()) == "Checkout Flow")
        #expect(ScopedResultLabel.label(base: "Checkout Flow", scope: TraceScope()) == "Checkout Flow")
    }
}
