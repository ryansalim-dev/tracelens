import Testing
@testable import TraceLensCore

@Suite("Hangs list rows")
struct HangsPresentationTests {
    @Test func fixtureListsEachHangWithStartDurationTypeStateAndCause() async throws {
        let trace = try await Fixtures.analyzed()
        guard case .rows(let rows) = HangsPresentation.content(for: trace) else {
            Issue.record("expected rows"); return
        }
        #expect(rows.map(\.id) == ["hang-1", "hang-2", "hang-3"])
        #expect(rows.map(\.start) == ["5.899s", "8.387s", "11.214s"])
        #expect(rows.map(\.duration) == ["712ms", "686ms", "338ms"])
        #expect(rows.map(\.type) == ["Hang", "Hang", "Microhang"])
        #expect(rows[0].mainThread.hasPrefix("Busy · "))
        #expect(rows[1].mainThread.hasPrefix("Blocked"))
        #expect(rows.allSatisfy { !$0.cause.isEmpty })
    }
}

extension HangsPresentationTests {
    @Test func hitchesAreListedAsHitchRowsInTimeOrderWithHangs() {
        let trace = syntheticTrace(
            hangs: [hang("hang-1", startSeconds: 2.0, durationMs: 400, cpu: nil, kind: .blocked)],
            hitches: [hitch("hitch-1", startSeconds: 0.5, durationMs: 33.4), hitch("hitch-2", startSeconds: 3.25, durationMs: 50)])
        #expect(HangsPresentation.content(for: trace) == .rows([
            HangRow(id: "hitch-1", start: "0.500s", duration: "33ms", type: "Hitch", severity: .warning,
                    mainThread: "–", cause: "Hitch hitch-1"),
            HangRow(id: "hang-1", start: "2.000s", duration: "400ms", type: "Hang", severity: .severe,
                    mainThread: "Blocked", cause: "Hang hang-1"),
            HangRow(id: "hitch-2", start: "3.250s", duration: "50ms", type: "Hitch", severity: .warning,
                    mainThread: "–", cause: "Hitch hitch-2"),
        ]))
    }
}

extension HangsPresentationTests {
    @Test func noHangsInScopeWhenHangsTrackRecordedButEmpty() {
        #expect(HangsPresentation.content(for: syntheticTrace()) == .noHangs)
    }

    @Test func noHangsTrackWhenNeitherHangsNorHitchesWereRecorded() {
        #expect(HangsPresentation.content(for: syntheticTrace(capabilities: TraceCapabilities())) == .noHangsTrack)
    }
}

@Suite("Hangs selection")
struct HangsSelectionTests {
    let rows = [HangRow(id: "hang-1", start: "", duration: "", type: "Hang", severity: .severe, mainThread: "", cause: ""),
                HangRow(id: "hang-2", start: "", duration: "", type: "Hang", severity: .severe, mainThread: "", cause: "")]

    @Test func firstRowIsSelectedWhenNothingIs() {
        #expect(HangsPresentation.selection(nil, in: rows) == "hang-1")
    }

    @Test func storedSelectionIsKeptWhenItIsListed() {
        #expect(HangsPresentation.selection("hang-2", in: rows) == "hang-2")
    }

    @Test func selectionFromAnotherResultFallsBackToFirstRow() {
        #expect(HangsPresentation.selection("hang-9", in: rows) == "hang-1")
    }
}

private func syntheticTrace(
    capabilities: TraceCapabilities = { var c = TraceCapabilities(); c.hasTimeProfiler = true; c.hasHangs = true; return c }(),
    hangs: [HangIncident] = [],
    hitches: [HitchIncident] = []
) -> AnalyzedTrace {
    AnalyzedTrace(tracePath: "/tmp/synthetic.trace", label: "Synthetic", runs: [TraceRun(number: 1, name: "Run 1")],
                  processes: [ProcessTrack(title: "App (1)")], scope: TraceScope(), capabilities: capabilities,
                  metrics: TraceMetrics(durationSeconds: 10), verdict: HealthVerdict(level: .healthy, reasons: []),
                  findings: [], hangs: hangs, hitches: hitches, callTree: nil, hotspots: [], banners: [],
                  rawTOC: "TOC", binaryImages: [])
}

private func hang(_ id: String, startSeconds: Double, durationMs: Double, cpu: Double? = 90,
                  kind: HangKind = .busy) -> HangIncident {
    HangIncident(id: id, startNs: UInt64(startSeconds * 1e9), durationMs: durationMs, hangType: "Hang", severity: .severe,
                 kind: kind, mainThreadCPUPercent: cpu, headline: "Hang \(id)", triggerAppFrame: nil, heaviestStack: [],
                 blockingCalls: [], detectedCategories: [])
}

private func hitch(_ id: String, startSeconds: Double, durationMs: Double) -> HitchIncident {
    HitchIncident(id: id, startNs: UInt64(startSeconds * 1e9), durationMs: durationMs, severity: .warning,
                  headline: "Hitch \(id)", triggerAppFrame: nil, heaviestStack: [], detectedCategories: [])
}

extension HangsPresentationTests {
    /// The line under a Hang's headline in the detail pane.
    @Test func hangSummaryGivesDurationStartMainThreadStateAndCPU() {
        #expect(HangsPresentation.summary(for: hang("hang-1", startSeconds: 5.899, durationMs: 712, cpu: 91.6))
                == "712ms at 5.899s · main thread busy · 92% CPU")
        #expect(HangsPresentation.summary(for: hang("hang-2", startSeconds: 8.387, durationMs: 686, cpu: nil, kind: .blocked))
                == "686ms at 8.387s · main thread blocked")
    }

    @Test func hitchSummaryGivesDurationAndStart() {
        #expect(HangsPresentation.summary(for: hitch("hitch-1", startSeconds: 0.5, durationMs: 33.4)) == "33ms at 0.500s")
    }
}
