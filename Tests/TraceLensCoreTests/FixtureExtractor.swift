import Foundation
@testable import TraceLensCore

/// Serves recorded Xcode 27.2 xctrace output for the HitchyCart fixture trace.
struct FixtureExtractor: TraceExtractor {
    static let traceURL = Fixtures.directory // any existing path works as the "trace"

    func runs(trace: URL) async throws -> [TraceRun] {
        TraceListParsers.runs(try Fixtures.text("list-runs.txt"))
    }

    func runInfo(trace: URL) async throws -> [TraceRunInfo] {
        RunInfoParser.parse(try Fixtures.text("export-toc.xml"))
    }

    func tableOfContents(trace: URL, run: Int) async throws -> (toc: TraceTOC, raw: String) {
        let raw = try Fixtures.text("toc.md")
        return (TraceTOC.parse(raw), raw)
    }

    func tracks(trace: URL, run: Int, type: String) async throws -> [String] {
        switch type {
        case "Process": TraceListParsers.tracks(try Fixtures.text("list-tracks-process.txt"))
        case "Process/Thread": TraceListParsers.tracks(try Fixtures.text("list-tracks-thread.txt"))
        default: []
        }
    }

    func callTree(trace: URL, query: CallTreeQuery) async throws -> CallTreeNode? {
        if query.track.contains("/Main Thread") {
            // Hang windows are numbered longest first, like the recorded fixtures.
            let hangs = IntervalListParser.hangs(try Fixtures.text("hangs-list.md")).sorted { $0.durationMs > $1.durationMs }
            guard let index = hangs.firstIndex(where: { $0.startNs == query.timeStartNs }) else { return nil }
            let prefix = query.detail == "Profile: System Calls" ? "syscalls-main-hang" : "calltree-main-hang"
            let text = try Fixtures.text("\(prefix)\(index + 1).md")
            return await LargeStack.run { CallTreeMarkdownParser.parse(text)?.first }
        }
        let text = try Fixtures.text("calltree-process.md")
        return await LargeStack.run { CallTreeMarkdownParser.parse(text)?.first }
    }

    func triageHangs(trace: URL, run: Int, process: ProcessTrack) async throws -> TriageReport {
        let text = try Fixtures.text("triage-hangs.md")
        return await LargeStack.run { TriageMarkdownParser.parse(text) }
    }

    func hangList(trace: URL, run: Int) async throws -> [HangListRow] {
        IntervalListParser.hangs(try Fixtures.text("hangs-list.md"))
    }

    func binaryImages(trace: URL, run: Int) async throws -> [BinaryImage] {
        TraceListParsers.binaryImages(try Fixtures.text("binary-images.xml"))
    }

    func averageCPUUsage(trace: URL, run: Int, track: String, timeStartNs: UInt64?, durationNs: UInt64?) async throws -> Double? {
        FixedWidthSummary.parse(try Fixtures.text("main-thread-cpu-summary.txt"))?.rows.first?.percent("Avg CPU Usage")
    }

    func symbolicate(trace: URL, output: URL, dsym: URL?) async throws -> String { "" }
}

extension Fixtures {
    /// The fixture trace analyzed end to end (cached per test process).
    static func analyzed() async throws -> AnalyzedTrace {
        try await AnalyzedCache.shared.get()
    }
}

actor AnalyzedCache {
    static let shared = AnalyzedCache()
    private var value: AnalyzedTrace?

    func get() async throws -> AnalyzedTrace {
        if let value { return value }
        let orchestrator = TraceAnalysisOrchestrator(extractor: FixtureExtractor(), store: nil)
        let result = try await orchestrator.analyze(traceURL: FixtureExtractor.traceURL, label: "Checkout Flow")
        value = result
        return result
    }
}
