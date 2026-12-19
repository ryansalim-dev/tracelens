import Foundation
import Testing
import TraceLensCLI
@testable import TraceLensCore

/// `tracelens diff` through the CLI seam: explicit pair, `--previous`, Markdown and `--json`.
@Suite("tracelens diff")
struct CLIDiffTests {
    static let simTarget = "sim-hitchycart-tracelensdiscoverytmp"

    @Test func diffTwoResultsPrintsMarkdownAndJSON() async throws {
        let cli = try CLIHarness()
        try cli.prepareRecording()

        #expect(await cli.run("record", "--target", Self.simTarget, "--flow", "checkout").exitCode == 0)
        let first = try #require(try await cli.run("stop", "--json").json()["resultID"] as? String)
        cli.clock.advance(by: 60)
        #expect(await cli.run("record", "--target", Self.simTarget, "--flow", "checkout").exitCode == 0)
        let second = try #require(try await cli.run("stop", "--json").json()["resultID"] as? String)

        let md = await cli.run("diff", first, second)
        let jsonOut = await cli.run("diff", first, second, "--json")

        #expect(md.exitCode == 0, "\(md.stderr)")
        #expect(md.stdout.contains(first) && md.stdout.contains(second))
        #expect(md.stdout.contains("Verdict:"))
        #expect(md.stdout.contains("same binary"))

        #expect(jsonOut.exitCode == 0, "\(jsonOut.stderr)")
        let json = try jsonOut.json()
        #expect(json["beforeID"] as? String == first)
        #expect(json["afterID"] as? String == second)
        let warnings = try #require(json["warnings"] as? [[String: Any]])
        #expect(warnings.contains { $0["kind"] as? String == "sameBinary" })
        let findings = try #require(json["findings"] as? [[String: Any]])
        #expect(!findings.isEmpty)
        #expect(findings.allSatisfy { $0["status"] as? String == "unchanged" })
    }

    @Test func diffPreviousPicksEarlierSameFlowAndTargetAndFailsWhenNoneExists() async throws {
        let cli = try CLIHarness()
        try cli.prepareRecording()

        #expect(await cli.run("record", "--target", Self.simTarget, "--flow", "checkout").exitCode == 0)
        let first = try #require(try await cli.run("stop", "--json").json()["resultID"] as? String)

        // No earlier Result yet -> exit code 3 (Result not found).
        let noneYet = await cli.run("diff", "--previous", first)
        #expect(noneYet.exitCode == 3)
        #expect(noneYet.stderr.contains("No earlier Result"))

        // A different Flow in between must be ignored by --previous.
        #expect(await cli.run("record", "--target", Self.simTarget, "--flow", "browse").exitCode == 0)
        _ = await cli.run("stop")

        #expect(await cli.run("record", "--target", Self.simTarget, "--flow", "checkout").exitCode == 0)
        let second = try #require(try await cli.run("stop", "--json").json()["resultID"] as? String)

        let prev = await cli.run("diff", "--previous", second, "--json")
        #expect(prev.exitCode == 0, "\(prev.stderr)")
        let json = try prev.json()
        #expect(json["beforeID"] as? String == first)
        #expect(json["afterID"] as? String == second)
    }

    @Test func diffRejectsInvalidArgumentCombinations() async throws {
        let cli = try CLIHarness()

        #expect(await cli.run("diff", "res_1").exitCode == 2)
        #expect(await cli.run("diff", "--previous", "res_1", "res_2").exitCode == 2)
    }
}
