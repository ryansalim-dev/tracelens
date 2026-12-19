import Foundation
import Testing
@testable import TraceLensCore

/// Writes the fixture analysis outputs to $TRACELENS_DUMP_DIR for manual review.
@Suite("Dump outputs", .enabled(if: ProcessInfo.processInfo.environment["TRACELENS_DUMP_DIR"] != nil))
struct DumpTests {
    @Test func dump() async throws {
        let dir = URL(fileURLWithPath: ProcessInfo.processInfo.environment["TRACELENS_DUMP_DIR"]!)
        let env = ProcessInfo.processInfo.environment
        let trace: AnalyzedTrace
        if let path = env["TRACELENS_DUMP_TRACE"] {
            // Analyze a real trace instead of the fixtures (optionally symbolicated with a dSYM).
            let home = FileManager.default.temporaryDirectory.appendingPathComponent("tl-dump-\(UUID().uuidString)")
            defer { try? FileManager.default.removeItem(at: home) }
            let store = try SharedResultStore(paths: StorePaths(root: home))
            let request = AnalysisRequest(traceURL: URL(fileURLWithPath: path), dsym: env["TRACELENS_DUMP_DSYM"].map { URL(fileURLWithPath: $0) })
            trace = try await TraceAnalysisOrchestrator(store: store).analyzeAndStore(request).trace
        } else {
            trace = try await Fixtures.analyzed()
        }
        let engine = PromptAndExportEngine()
        var summary = ""
        for f in trace.findings {
            summary += "[\(f.severity.displayName)] \(f.ruleID) score=\(Int(f.impactScore)) — \(f.title) — \(f.impactSummary) — linked=\(f.linkedIncidentIDs)\n"
        }
        for h in trace.hangs { summary += "HANG \(h.id): \(h.headline) cats=\(h.detectedCategories)\n" }
        summary += "\nBANNERS: \(trace.banners.map(\.message))\nVERDICT: \(trace.verdict.level) \(trace.verdict.summary)\n"
        try summary.write(to: dir.appendingPathComponent("findings.txt"), atomically: true, encoding: .utf8)
        var prompts = ""
        for f in trace.findings { prompts += engine.prompt(for: f, in: trace) + "\n\n---------\n\n" }
        try prompts.write(to: dir.appendingPathComponent("prompts.md"), atomically: true, encoding: .utf8)
        try engine.aiBundle(for: trace).write(to: dir.appendingPathComponent("ai-bundle.md"), atomically: true, encoding: .utf8)
        try engine.digestJSON(for: trace).write(to: dir.appendingPathComponent("trace-digest.json"))
    }
}
