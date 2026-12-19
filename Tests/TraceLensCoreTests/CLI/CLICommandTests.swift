import Foundation
import Testing
import TraceLensCLI
@testable import TraceLensCore

@Suite("tracelens analyze")
struct CLIAnalyzeTests {
    @Test func storesResultInSharedStoreAndPrintsItsID() async throws {
        let cli = try CLIHarness()
        try cli.makeTrace()

        let result = await cli.run("analyze", "Checkout.trace")

        #expect(result.exitCode == 0)
        // The app reads the same store: a separate connection sees the Result.
        let stored = try await SharedResultStore(paths: cli.paths).list()
        let id = try #require(stored.first?.resultID)
        #expect(stored.count == 1)
        #expect(result.stdout.contains(id))
        #expect(result.stdout.contains("Critical"))
        #expect(result.stdout.contains("`tracelens show \(id)`"))
    }

    @Test func jsonReportsTheStoredResult() async throws {
        let cli = try CLIHarness()
        try cli.makeTrace()

        let json = try await cli.run("analyze", "Checkout.trace", "--label", "Checkout before fix", "--json").json()

        let stored = try #require(try await SharedResultStore(paths: cli.paths).list().first)
        #expect(json["resultID"] as? String == stored.resultID)
        #expect(json["label"] as? String == "Checkout before fix")
        #expect(json["findingCount"] as? Int == stored.findingCount)
    }

    @Test func missingTraceIsAUsageError() async throws {
        let cli = try CLIHarness()

        let result = await cli.run("analyze", "Missing.trace")

        #expect(result.exitCode == 2)
        #expect(result.stdout.isEmpty)
        #expect(result.stderr == "error: No trace at \(cli.workingDirectory.appendingPathComponent("Missing.trace").path).\n")
        #expect(try await SharedResultStore(paths: cli.paths).list().isEmpty)
    }

    @Test func extractorFailureFailsWithAnalysisFailed() async throws {
        let cli = try CLIHarness(extractor: FailingExtractor())
        try cli.makeTrace()

        let result = await cli.run("analyze", "Checkout.trace")

        #expect(result.exitCode == 4)
        #expect(result.stderr.hasPrefix("error: Analysis of Checkout.trace failed: "))
        #expect(result.stderr.split(separator: "\n").count == 1)
    }
}

@Suite("tracelens usage and help")
struct CLIUsageTests {
    @Test func helpDocumentsCommandsAndExitCodes() async throws {
        let cli = try CLIHarness()

        let result = await cli.run("--help")

        #expect(result.exitCode == 0)
        for text in ["analyze", "list", "show", "TRACELENS_HOME", "3  Result not found", "4  analysis failed", "2  usage error"] {
            #expect(result.stdout.contains(text))
        }
    }

    @Test(arguments: ["analyze", "list", "show", "targets"])
    func everyCommandHasHelp(command: String) async throws {
        let cli = try CLIHarness()

        let result = await cli.run(command, "--help")

        #expect(result.exitCode == 0)
        #expect(result.stdout.contains("USAGE: tracelens \(command)"))
        #expect(result.stdout.contains("--json"))
    }

    @Test func unknownCommandOrOptionIsAUsageError() async throws {
        let cli = try CLIHarness()

        for arguments in [["frobnicate"], ["list", "--bogus"], ["list", "--limit", "0"]] {
            let result = await TraceLensCLI.run(arguments, dependencies: cli.dependencies)
            #expect(result.exitCode == 2)
            #expect(result.stdout.isEmpty)
            #expect(!result.stderr.isEmpty)
        }
    }
}

/// An extractor whose every read fails, like `xctrace` on a corrupt trace.
private struct FailingExtractor: TraceExtractor {
    struct Failure: Error, LocalizedError {
        var errorDescription: String? { "xcrun xctrace failed with exit code 1:\nTrace file is corrupt" }
    }

    func runs(trace: URL) async throws -> [TraceRun] { throw Failure() }
    func runInfo(trace: URL) async throws -> [TraceRunInfo] { throw Failure() }
    func tableOfContents(trace: URL, run: Int) async throws -> (toc: TraceTOC, raw: String) { throw Failure() }
    func tracks(trace: URL, run: Int, type: String) async throws -> [String] { throw Failure() }
    func callTree(trace: URL, query: CallTreeQuery) async throws -> CallTreeNode? { throw Failure() }
    func triageHangs(trace: URL, run: Int, process: ProcessTrack) async throws -> TriageReport { throw Failure() }
    func hangList(trace: URL, run: Int) async throws -> [HangListRow] { throw Failure() }
    func binaryImages(trace: URL, run: Int) async throws -> [BinaryImage] { throw Failure() }
    func averageCPUUsage(trace: URL, run: Int, track: String, timeStartNs: UInt64?, durationNs: UInt64?) async throws -> Double? { throw Failure() }
    func symbolicate(trace: URL, output: URL, dsym: URL?) async throws -> String { throw Failure() }
}

@Suite("tracelens list")
struct CLIListTests {
    @Test func listsStoredResultsAsMarkdown() async throws {
        let cli = try CLIHarness()
        let id = try await cli.analyzeFixture()

        let result = await cli.run("list")

        #expect(result.exitCode == 0)
        #expect(result.stdout.contains(id))
        #expect(result.stdout.contains("Checkout"))
        #expect(result.stdout.contains("Critical"))
        #expect(result.stdout.contains("`tracelens show --latest`"))
    }

    @Test func listsStoredResultsAsJSON() async throws {
        let cli = try CLIHarness()
        let id = try await cli.analyzeFixture()

        let result = await cli.run("list", "--json")

        let json = try result.json()
        let results = try #require(json["results"] as? [[String: Any]])
        #expect(results.map { $0["resultID"] as? String } == [id])
        #expect((results.first?["verdict"] as? [String: Any])?["level"] as? String == "Critical")
    }

    @Test func emptyStoreSuggestsAnalyze() async throws {
        let cli = try CLIHarness()

        let result = await cli.run("list")

        #expect(result.exitCode == 0)
        #expect(result.stdout.contains("No Results"))
        #expect(result.stdout.contains("`tracelens analyze <file.trace>`"))
    }
}

@Suite("tracelens show")
struct CLIShowTests {
    @Test func printsVerdictAndRankedFindingsWithIDs() async throws {
        let cli = try CLIHarness()
        let id = try await cli.analyzeFixture()
        let digest = try #require(try await SharedResultStore(paths: cli.paths).digest(id))

        let result = await cli.run("show", id)

        #expect(result.exitCode == 0)
        #expect(result.stdout.contains(id))
        #expect(result.stdout.contains("Critical"))
        #expect(result.stdout.contains("MT-JSON-DECODE"))
        // Every Finding is listed with its id, in rank order.
        let positions = digest.findings.map { result.stdout.range(of: "`\($0.id)`")?.lowerBound }
        #expect(!positions.contains(nil))
        #expect(positions.compactMap { $0 } == positions.compactMap { $0 }.sorted())
        #expect(result.stdout.contains("Next: `tracelens"))
    }

    @Test func latestShowsTheNewestResult() async throws {
        let cli = try CLIHarness()
        _ = try await cli.analyzeFixture()
        try cli.makeTrace(named: "Second.trace")
        let second = try await cli.run("analyze", "Second.trace", "--json").json()["resultID"] as? String

        let result = await cli.run("show", "--latest")

        #expect(result.exitCode == 0)
        #expect(result.stdout.contains(try #require(second)))
    }

    @Test func jsonIsParseableAndEquivalent() async throws {
        let cli = try CLIHarness()
        let id = try await cli.analyzeFixture()
        let digest = try #require(try await SharedResultStore(paths: cli.paths).digest(id))

        let json = try await cli.run("show", id, "--json").json()

        #expect(json["resultID"] as? String == id)
        let verdict = try #require(json["verdict"] as? [String: Any])
        #expect(verdict["level"] as? String == "Critical")
        let findings = try #require(json["findings"] as? [[String: Any]])
        #expect(findings.map { $0["id"] as? String } == digest.findings.map(\.id))
        #expect(findings.first?["rank"] as? Int == 1)
        #expect(findings.contains { $0["ruleID"] as? String == "MT-JSON-DECODE" })
    }

    @Test func unknownIDFailsWithResultNotFound() async throws {
        let cli = try CLIHarness()

        let result = await cli.run("show", "res_19990101_001")

        #expect(result.exitCode == 3)
        #expect(result.stdout.isEmpty)
        #expect(result.stderr == "error: No Result with id res_19990101_001. Run `tracelens list` to see stored Results.\n")
    }

    @Test func latestOnEmptyStoreFailsWithResultNotFound() async throws {
        let cli = try CLIHarness()

        let result = await cli.run("show", "--latest", "--json")

        #expect(result.exitCode == 3)
        #expect(result.stderr.split(separator: "\n").count == 1)
    }

    @Test func idAndLatestTogetherIsAUsageError() async throws {
        let cli = try CLIHarness()

        #expect(await cli.run("show", "res_1", "--latest").exitCode == 2)
        #expect(await cli.run("show").exitCode == 2)
    }
}
