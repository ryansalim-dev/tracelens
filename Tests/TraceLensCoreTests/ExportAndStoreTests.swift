import Foundation
import Testing
@testable import TraceLensCore

@Suite("Path sanitization")
struct PathSanitizerTests {
    @Test func stripsHomeDirectories() {
        let s = PathSanitizer()
        #expect(s.path("/Users/jane/Developer/App/Sources/A.swift") == "~/Developer/App/Sources/A.swift")
        #expect(s.text("at /Users/jane/x and /Users/bob/y") == "at ~/x and ~/y")
    }

    @Test func makesRepoPathsRelative() {
        let s = PathSanitizer(repoRoot: "/Users/jane/Developer/App/")
        #expect(s.path("/Users/jane/Developer/App/Sources/A.swift") == "Sources/A.swift")
        #expect(s.path("/Users/jane/Other/B.swift") == "~/Other/B.swift")
    }

    @Test func canBeDisabled() {
        let s = PathSanitizer(enabled: false)
        #expect(s.path("/Users/jane/x") == "/Users/jane/x")
    }
}

@Suite("Prompts and exports")
struct ExportTests {
    @Test func promptHasAllSections() async throws {
        let trace = try await Fixtures.analyzed()
        let finding = try #require(trace.findings.first { $0.ruleID == "MT-JSON-DECODE" })
        let prompt = PromptAndExportEngine().prompt(for: finding, in: trace)
        #expect(prompt.hasPrefix("# Performance Investigation: [MT-JSON-DECODE]"))
        for section in ["## Measured Impact", "## Evidence (Representative Pruned Stack)", "## Source Search Terms", "## Investigation Instructions"] {
            #expect(prompt.contains(section))
        }
        #expect(prompt.contains("`FeedMapper`"))
        #expect(prompt.contains("Rank #"))
        #expect(!prompt.contains("/Users/"))
        // ~400–900 tokens at roughly 4 characters per token.
        #expect(prompt.count < 900 * 4)
    }

    @Test func promptIncludesSourceSnippetWhenRepoAttached() async throws {
        let trace = try await Fixtures.analyzed()
        let finding = try #require(trace.findings.first { $0.ruleID == "MT-JSON-DECODE" })
        let repo = URL(fileURLWithPath: #filePath).deletingLastPathComponent().deletingLastPathComponent().deletingLastPathComponent()
        let engine = PromptAndExportEngine(repoResolver: RepoSourceResolver(repoRoot: repo))
        let prompt = engine.prompt(for: finding, in: trace)
        #expect(prompt.contains("## Source Context (`Samples/HitchyCart/Sources/HitchyCartApp.swift:126`)"))
        #expect(prompt.contains("try! JSONDecoder().decode(CartResponse.self, from: data)"))

        var options = ExportOptions()
        options.includeSourceSnippets = false
        let without = PromptAndExportEngine(options: options, repoResolver: RepoSourceResolver(repoRoot: repo)).prompt(for: finding, in: trace)
        #expect(!without.contains("## Source Context"))
    }

    @Test func aiBundleRespectsBudget() async throws {
        let trace = try await Fixtures.analyzed()
        for detail in ExportOptions.Detail.allCases {
            let bundle = PromptAndExportEngine(options: ExportOptions(detail: detail)).aiBundle(for: trace)
            #expect(bundle.count <= detail.tokenBudget * 4 + 200)
            #expect(bundle.contains("VERDICT") || bundle.contains("Verdict"))
            #expect(!bundle.contains("/Users/"))
        }
    }

    @Test func digestIsVersionedAndSanitized() async throws {
        let trace = try await Fixtures.analyzed()
        let data = try PromptAndExportEngine().digestJSON(for: trace)
        let json = try #require(try JSONSerialization.jsonObject(with: data) as? [String: Any])
        #expect(json["schemaVersion"] as? String == "1.0")
        #expect(!String(decoding: data, as: UTF8.self).contains("/Users/"))
    }
}

@Suite("Shared result store")
struct StoreTests {
    @Test func saveListAndReopen() async throws {
        let root = FileManager.default.temporaryDirectory.appendingPathComponent("tracelens-store-\(UUID().uuidString)")
        defer { try? FileManager.default.removeItem(at: root) }
        let store = try SharedResultStore(paths: StorePaths(root: root))
        let trace = try await Fixtures.analyzed()

        let first = try await store.save(trace, source: .imported, cacheKey: "abc")
        let second = try await store.save(trace, source: .recorded(buildID: "sim-hitchy"), cacheKey: "def")
        #expect(first.resultID.hasPrefix("res_"))
        #expect(first.resultID.hasSuffix("_001"))
        #expect(second.resultID.hasSuffix("_002"))

        let list = try await store.list()
        #expect(list.count == 2)
        #expect(try await store.record(cacheKey: "abc")?.resultID == first.resultID)

        let reopened = try #require(try await store.digest(first.resultID))
        #expect(reopened.findings == trace.findings)
        #expect(reopened.callTree?.nodeCount == trace.callTree?.nodeCount)

        try await store.rename(first.resultID, label: "Baseline")
        #expect(try await store.record(first.resultID)?.label == "Baseline")
        #expect(try await store.digest(first.resultID)?.label == "Baseline")

        // A second connection (like the CLI) sees the same data while the first is open.
        let other = try SharedResultStore(paths: StorePaths(root: root))
        #expect(try await other.list().count == 2)

        try await store.delete(second.resultID)
        #expect(try await other.list().count == 1)
        #expect(FileManager.default.fileExists(atPath: root.appendingPathComponent("results.sqlite-wal").path))
    }
}

@Suite("Health verdict")
struct VerdictTests {
    @Test func bands() {
        var caps = TraceCapabilities()
        caps.hasHangs = true
        caps.hasTimeProfiler = true
        let calc = HealthVerdictCalculator()
        #expect(calc.verdict(metrics: TraceMetrics(durationSeconds: 60, mainThreadCPUPercent: 10), capabilities: caps).level == .healthy)
        #expect(calc.verdict(metrics: TraceMetrics(durationSeconds: 60, mainThreadCPUPercent: 10, hangCount: 1, totalHangMs: 150, worstHangMs: 150), capabilities: caps).level == .needsAttention)
        #expect(calc.verdict(metrics: TraceMetrics(durationSeconds: 60, mainThreadCPUPercent: 10, hangCount: 1, totalHangMs: 600, worstHangMs: 600), capabilities: caps).level == .critical)
        #expect(calc.verdict(metrics: TraceMetrics(durationSeconds: 60, mainThreadCPUPercent: 80), capabilities: caps).level == .critical)
        #expect(calc.verdict(metrics: TraceMetrics(durationSeconds: 60, mainThreadCPUPercent: 50), capabilities: caps).level == .needsAttention)
    }
}

/// Runs the real `xcrun xctrace` pipeline against the locally recorded fixture trace, when present.
@Suite("Real-trace smoke", .enabled(if: FileManager.default.fileExists(atPath: RealTrace.url.path)))
struct RealTraceSmokeTests {
    @Test func analyzesRecordedTrace() async throws {
        let orchestrator = TraceAnalysisOrchestrator(extractor: XCTrace27Extractor(), store: nil)
        let trace = try await orchestrator.analyze(traceURL: RealTrace.url, label: "Smoke")
        #expect(trace.metrics.hangCount == 3)
        let rules = Set(trace.findings.map(\.ruleID))
        #expect(rules.contains("MT-JSON-DECODE"))
        #expect(rules.contains("LOCK-MAIN-SEMAPHORE"))
        #expect(rules.contains("UI-CA-COMMIT-WAIT"))
    }
}

enum RealTrace {
    static let url = URL(fileURLWithPath: #filePath)
        .deletingLastPathComponent().deletingLastPathComponent().deletingLastPathComponent()
        .appendingPathComponent(".fixtures-raw/all-pillars.trace")
}
