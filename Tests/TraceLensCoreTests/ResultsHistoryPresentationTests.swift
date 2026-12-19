import Foundation
import Testing
@testable import TraceLensCore

@Suite("Results History presentation")
struct ResultsHistoryPresentationTests {
    @Test func recordedResultIsGroupedUnderItsFlow() {
        let record = makeRecord("res_1", label: "Checkout run", flow: "checkout")

        let groups = ResultsHistory.groups(from: [record])

        #expect(groups.map(\.title) == ["checkout"])
        #expect(groups.first?.entries.map(\.record.resultID) == ["res_1"])
    }

    @Test func resultsOfOneFlowShareAGroupAndGroupsAreNewestFirst() {
        let records = [
            makeRecord("old-checkout", label: "Checkout", flow: "checkout", minutesAgo: 60, tracePath: "/t/1.trace"),
            makeRecord("new-checkout", label: "Checkout", flow: "checkout", minutesAgo: 5, tracePath: "/t/2.trace"),
            makeRecord("onboarding", label: "Onboarding", flow: "onboarding", minutesAgo: 30, tracePath: "/t/3.trace"),
        ]

        let groups = ResultsHistory.groups(from: records)

        #expect(groups.map(\.title) == ["checkout", "onboarding"])
        #expect(groups.first?.entries.map(\.record.resultID) == ["new-checkout", "old-checkout"])
    }

    @Test func importedResultsWithoutAFlowAreGroupedByLabelWithoutTheScopeSuffix() {
        let records = [
            makeRecord("scoped", label: "all-pillars [5.2–9.0s]", minutesAgo: 1, run: 2),
            makeRecord("whole", label: "all-pillars", minutesAgo: 10),
        ]

        let groups = ResultsHistory.groups(from: records)

        #expect(groups.map(\.title) == ["all-pillars"])
        #expect(groups.first?.entries.map(\.record.resultID) == ["scoped", "whole"])
    }

    @Test func scopedResultNestsUnderTheWholeTraceResultOfTheSameTraceRunAndProcess() throws {
        let records = [
            makeRecord("scope-late", label: "Checkout [9.0–12.0s]", flow: "checkout", minutesAgo: 1, window: (9, 12)),
            makeRecord("scope-early", label: "Checkout [5.2–9.0s]", flow: "checkout", minutesAgo: 2, window: (5.2, 9)),
            makeRecord("other-process", label: "Checkout [1.0–2.0s]", flow: "checkout", minutesAgo: 3,
                       process: "Widget (11)", window: (1, 2)),
            makeRecord("whole", label: "Checkout", flow: "checkout", minutesAgo: 10),
        ]

        let groups = ResultsHistory.groups(from: records)

        let entries = try #require(groups.first?.entries)
        #expect(entries.map(\.record.resultID) == ["other-process", "whole"])
        #expect(entries.last?.children.map(\.resultID) == ["scope-late", "scope-early"])
        #expect(entries.first?.children.isEmpty == true)
    }

    @Test func scopedResultWhoseWholeTraceResultIsGoneAppearsDirectlyInItsGroup() {
        let records = [
            makeRecord("orphan", label: "Checkout [5.2–9.0s]", flow: "checkout", minutesAgo: 1, window: (5.2, 9)),
            makeRecord("other-trace", label: "Checkout", flow: "checkout", minutesAgo: 10, tracePath: "/t/other.trace"),
        ]

        let groups = ResultsHistory.groups(from: records)

        #expect(groups.map(\.title) == ["checkout"])
        #expect(groups.first?.entries.map(\.record.resultID) == ["orphan", "other-trace"])
        #expect(groups.first?.entries.allSatisfy(\.children.isEmpty) == true)
    }

    @Test func scopedResultNestsOnlyUnderTheNewestWholeTraceResult() {
        let records = [
            makeRecord("reanalysed", label: "Checkout", flow: "checkout", minutesAgo: 1),
            makeRecord("scoped", label: "Checkout [5.2–9.0s]", flow: "checkout", minutesAgo: 5, window: (5.2, 9)),
            makeRecord("first", label: "Checkout", flow: "checkout", minutesAgo: 10),
        ]

        let entries = ResultsHistory.groups(from: records).first?.entries ?? []

        #expect(entries.map(\.record.resultID) == ["reanalysed", "first"])
        #expect(entries.map { $0.children.map(\.resultID) } == [["scoped"], []])
    }

    @Test func nestedScopedRowIsTitledByItsWindowAndOtherRowsByTheirLabel() {
        #expect(ResultsHistory.childTitle(for: makeRecord("s", label: "Checkout [5.200–9.000s]", window: (5.2, 9))) == "5.2–9.0s")
        #expect(ResultsHistory.childTitle(for: makeRecord("s", label: "Renamed", window: (5.2, 9))) == "Renamed")
    }

    /// The window comes from the Result's Scope, not from text in its label.
    @Test func nestedScopedRowShowsItsScopeWindowEvenWhenTheLabelSuffixDiffers() {
        #expect(ResultsHistory.childTitle(for: makeRecord("s", label: "Checkout [5.2–9.0s]", window: (5.2, 9))) == "5.2–9.0s")
    }
}

// MARK: - Synthetic records

private let base = Date(timeIntervalSince1970: 1_800_000_000)

/// A Result recorded `minutesAgo` before a fixed reference time; scoped when `window` (seconds) is given.
private func makeRecord(
    _ id: String, label: String, flow: String? = nil, minutesAgo: Double = 0, tracePath: String = "/traces/a.trace",
    run: Int = 1, process: String? = "HitchyCart (26798)", window: (Double, Double?)? = nil
) -> TraceResultRecord {
    let scope = TraceScope(
        runNumber: run, processTitle: process,
        timeStartNs: window.map { UInt64($0.0 * 1e9) }, timeEndNs: window?.1.map { UInt64($0 * 1e9) })
    return TraceResultRecord(
        resultID: id, label: label, createdAt: base.addingTimeInterval(-minutesAgo * 60), tracePath: tracePath,
        source: flow == nil ? .imported : .recorded(buildID: "build"), scope: scope, capabilities: TraceCapabilities(),
        symbolicationRatio: 1, healthLevel: .critical, verdictSummary: "", hangCount: 0, worstHangMs: 0, findingCount: 0,
        topFindingTitles: [], processName: process.map { $0.components(separatedBy: " (").first ?? $0 },
        durationSeconds: 25.9, metadata: RecordingMetadata(flowLabel: flow))
}
