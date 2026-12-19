import Foundation
import Testing
@testable import TraceLensCore

@Suite("Empty state presentation")
struct EmptyStatePresentationTests {
    @Test func recentResultsAreNewestFirstAndCapped() {
        let records = [
            makeRecord("res_a", label: "A", minutesAgo: 30, tracePath: "/t/a.trace"),
            makeRecord("res_b", label: "B", minutesAgo: 1, tracePath: "/t/b.trace"),
            makeRecord("res_c", label: "C", minutesAgo: 10, tracePath: "/t/c.trace"),
        ]

        let recent = EmptyStatePresentation.recentResults(from: records, limit: 2)

        #expect(recent.map(\.id) == ["res_b", "res_c"])
    }

    @Test func scopedResultsAreLeftOutUnlessTheirWholeTraceResultIsGone() {
        let records = [
            makeRecord("scoped", label: "all-pillars [5.2–9.0s]", minutesAgo: 1, tracePath: "/t/a.trace", window: (5.2, 9.0)),
            makeRecord("whole", label: "all-pillars", minutesAgo: 10, tracePath: "/t/a.trace"),
            makeRecord("orphan", label: "other [1.0–2.0s]", minutesAgo: 20, tracePath: "/t/b.trace", window: (1, 2)),
        ]

        let recent = EmptyStatePresentation.recentResults(from: records)

        #expect(recent.map(\.id) == ["whole", "orphan"])
    }

    @Test func detailNamesFlowProcessAndDurationWhenKnown() {
        let records = [
            makeRecord("recorded", label: "Checkout run", flow: "checkout", minutesAgo: 1, tracePath: "/t/a.trace"),
            makeRecord("imported", label: "all-pillars", minutesAgo: 2, tracePath: "/t/b.trace", process: nil, duration: 3),
        ]

        let recent = EmptyStatePresentation.recentResults(from: records)

        #expect(recent.map(\.title) == ["Checkout run", "all-pillars"])
        #expect(recent.map(\.detail) == ["checkout · HitchyCart · 25.9s", "3.0s"])
    }
}

private let base = Date(timeIntervalSince1970: 1_800_000_000)

private func makeRecord(
    _ id: String, label: String, flow: String? = nil, minutesAgo: Double = 0, tracePath: String = "/traces/a.trace",
    process: String? = "HitchyCart (26798)", window: (Double, Double)? = nil, duration: Double = 25.9
) -> TraceResultRecord {
    let scope = TraceScope(
        runNumber: 1, processTitle: process,
        timeStartNs: window.map { UInt64($0.0 * 1e9) }, timeEndNs: window.map { UInt64($0.1 * 1e9) })
    return TraceResultRecord(
        resultID: id, label: label, createdAt: base.addingTimeInterval(-minutesAgo * 60), tracePath: tracePath,
        source: flow == nil ? .imported : .recorded(buildID: "build"), scope: scope, capabilities: TraceCapabilities(),
        symbolicationRatio: 1, healthLevel: .critical, verdictSummary: "", hangCount: 0, worstHangMs: 0, findingCount: 0,
        topFindingTitles: [], processName: process.map { $0.components(separatedBy: " (").first ?? $0 },
        durationSeconds: duration, metadata: RecordingMetadata(flowLabel: flow))
}
