import Foundation
import Testing
import TraceLensCLI
@testable import TraceLensCore

/// The HitchyCart source the fixture's MT-JSON-DECODE Finding points at (line 126).
private let sampleSource = URL(fileURLWithPath: #filePath)
    .deletingLastPathComponent().deletingLastPathComponent().deletingLastPathComponent().deletingLastPathComponent()
    .appendingPathComponent("Samples/HitchyCart/Sources/HitchyCartApp.swift")

extension CLIHarness {
    /// Turns the working directory into a git repository holding the sample's source file.
    func makeGitRepo() throws {
        let fm = FileManager.default
        try fm.createDirectory(at: workingDirectory.appendingPathComponent(".git"), withIntermediateDirectories: true)
        try makeSourceTree(at: workingDirectory)
    }

    func makeSourceTree(at root: URL) throws {
        let sources = root.appendingPathComponent("Sources", isDirectory: true)
        try FileManager.default.createDirectory(at: sources, withIntermediateDirectories: true)
        try FileManager.default.copyItem(at: sampleSource, to: sources.appendingPathComponent("HitchyCartApp.swift"))
    }

    var settings: TraceLensSettings { TraceLensSettings.load(from: paths) }

    func trace(_ id: String) async throws -> AnalyzedTrace {
        try #require(try await SharedResultStore(paths: paths).digest(id))
    }

    /// The rank (1-based) of the fixture's MT-JSON-DECODE Finding.
    func jsonDecodeRank(_ id: String) async throws -> Int {
        try #require(try await trace(id).findings.firstIndex { $0.ruleID == "MT-JSON-DECODE" }) + 1
    }

    func run(in directory: URL, _ arguments: String...) async -> CLIOutput {
        var dependencies = dependencies
        dependencies.workingDirectory = directory
        return await TraceLensCLI.run(arguments, dependencies: dependencies)
    }
}

extension String {
    /// As the CLI prints it: with exactly one trailing newline added if missing.
    var printed: String { hasSuffix("\n") ? self : self + "\n" }
}

@Suite("tracelens prompt")
struct CLIPromptTests {
    @Test func matchesTheAppsAgentPrompt() async throws {
        let cli = try CLIHarness()
        let id = try await cli.analyzeFixture()
        let trace = try await cli.trace(id)

        for rank in 1...trace.findings.count {
            let result = await cli.run("prompt", id, "--finding", "\(rank)")

            #expect(result.exitCode == 0)
            // The app's "Copy Agent Prompt" calls the same engine with the same settings.
            #expect(result.stdout == cli.settings.exportEngine(for: trace).prompt(for: trace.findings[rank - 1], in: trace).printed)
        }
    }

    @Test func outsideARepoWithNothingSavedHasNoSnippetsAndNoError() async throws {
        let cli = try CLIHarness()
        let id = try await cli.analyzeFixture()
        let rank = try await cli.jsonDecodeRank(id)

        let result = await cli.run("prompt", id, "--finding", "\(rank)")

        #expect(result.exitCode == 0)
        #expect(result.stderr.isEmpty)
        #expect(result.stdout.hasPrefix("# Performance Investigation: [MT-JSON-DECODE]"))
        #expect(!result.stdout.contains("## Source Context"))
        #expect(cli.settings.repoRoots.isEmpty)
    }

    @Test func insideAGitRepoAttachesSnippetsAndSavesTheSourceRoot() async throws {
        let cli = try CLIHarness()
        let id = try await cli.analyzeFixture()
        let rank = try await cli.jsonDecodeRank(id)
        let process = try #require(try await cli.trace(id).processName)
        try cli.makeGitRepo()
        let subdirectory = cli.workingDirectory.appendingPathComponent("Sources", isDirectory: true)

        let result = await cli.run(in: subdirectory, "prompt", id, "--finding", "\(rank)")

        #expect(result.exitCode == 0)
        #expect(result.stdout.contains("## Source Context (`Sources/HitchyCartApp.swift:126`)"))
        #expect(result.stdout.contains("try! JSONDecoder().decode(CartResponse.self, from: data)"))
        #expect(cli.settings.repoRoots == [process: cli.workingDirectory.standardizedFileURL.path])
    }

    @Test func savedSourceRootWinsOverTheWorkingDirectorysRepo() async throws {
        let cli = try CLIHarness()
        let id = try await cli.analyzeFixture()
        let rank = try await cli.jsonDecodeRank(id)
        let process = try #require(try await cli.trace(id).processName)
        let saved = cli.home.deletingLastPathComponent().appendingPathComponent("saved-repo", isDirectory: true)
        try cli.makeSourceTree(at: saved)
        var settings = cli.settings
        settings.repoRoots[process] = saved.path
        try settings.save(to: cli.paths)
        try FileManager.default.createDirectory(at: cli.workingDirectory.appendingPathComponent(".git"), withIntermediateDirectories: true)

        let result = await cli.run("prompt", id, "--finding", "\(rank)")

        #expect(result.exitCode == 0)
        #expect(result.stdout.contains("## Source Context (`Sources/HitchyCartApp.swift:126`)"))
        #expect(cli.settings.repoRoots == [process: saved.path])
    }

    @Test func repoOverridesAndSavesTheSourceRoot() async throws {
        let cli = try CLIHarness()
        let id = try await cli.analyzeFixture()
        let rank = try await cli.jsonDecodeRank(id)
        let process = try #require(try await cli.trace(id).processName)
        try cli.makeGitRepo()
        _ = await cli.run("prompt", id, "--finding", "1") // saves the working directory's repo
        let other = cli.home.deletingLastPathComponent().appendingPathComponent("other-checkout", isDirectory: true)
        try cli.makeSourceTree(at: other)

        let result = await cli.run("prompt", id, "--finding", "\(rank)", "--repo", "../other-checkout")

        #expect(result.exitCode == 0)
        #expect(result.stdout.contains("## Source Context (`Sources/HitchyCartApp.swift:126`)"))
        #expect(cli.settings.repoRoots == [process: other.standardizedFileURL.path])
    }

    @Test func repoThatIsNotAFolderIsAUsageError() async throws {
        let cli = try CLIHarness()
        let id = try await cli.analyzeFixture()

        let result = await cli.run("prompt", id, "--finding", "1", "--repo", "Missing")

        #expect(result.exitCode == 2)
        #expect(result.stderr == "error: No folder at \(cli.workingDirectory.appendingPathComponent("Missing").path).\n")
        #expect(cli.settings.repoRoots.isEmpty)
    }

    @Test(arguments: ["0", "99", "-1", "finding_bogus"])
    func findingThatDoesNotExistIsAUsageError(finding: String) async throws {
        let cli = try CLIHarness()
        let id = try await cli.analyzeFixture()

        let result = await cli.run("prompt", id, "--finding=\(finding)")

        #expect(result.exitCode == 2)
        #expect(result.stdout.isEmpty)
        #expect(result.stderr.hasPrefix("error: Result \(id) has no Finding"))
        #expect(result.stderr.contains("`tracelens show \(id)`"))
    }

    @Test func findingCanBeGivenByID() async throws {
        let cli = try CLIHarness()
        let id = try await cli.analyzeFixture()
        let second = try await cli.trace(id).findings[1]

        let byID = await cli.run("prompt", id, "--finding", second.id)

        #expect(byID.exitCode == 0)
        #expect(byID.stdout == (await cli.run("prompt", id, "--finding", "2")).stdout)
    }

    @Test func jsonCarriesThePromptAndTheFinding() async throws {
        let cli = try CLIHarness()
        let id = try await cli.analyzeFixture()
        let trace = try await cli.trace(id)
        let markdown = await cli.run("prompt", id, "--finding", "1")

        let json = try await cli.run("prompt", id, "--finding", "1", "--json").json()

        #expect(json["resultID"] as? String == id)
        #expect(json["rank"] as? Int == 1)
        #expect(json["findingID"] as? String == trace.findings[0].id)
        #expect(json["ruleID"] as? String == trace.findings[0].ruleID)
        #expect((json["prompt"] as? String)?.printed == markdown.stdout)
    }

    @Test func unknownResultFailsWithResultNotFound() async throws {
        let cli = try CLIHarness()

        let result = await cli.run("prompt", "res_19990101_001", "--finding", "1")

        #expect(result.exitCode == 3)
        #expect(result.stderr == "error: No Result with id res_19990101_001. Run `tracelens list` to see stored Results.\n")
    }

    @Test func missingFindingOptionIsAUsageError() async throws {
        let cli = try CLIHarness()

        #expect(await cli.run("prompt", "res_1").exitCode == 2)
    }

    @Test func helpDocumentsTheFindingExitCode() async throws {
        let cli = try CLIHarness()

        let result = await cli.run("prompt", "--help")

        #expect(result.exitCode == 0)
        for text in ["USAGE: tracelens prompt", "--finding", "--repo", "--json", "exit code 2"] {
            #expect(result.stdout.contains(text))
        }
    }
}

@Suite("tracelens export")
struct CLIExportTests {
    @Test func matchesTheAppsAIExport() async throws {
        let cli = try CLIHarness()
        let id = try await cli.analyzeFixture()
        let trace = try await cli.trace(id)

        let result = await cli.run("export", id)

        #expect(result.exitCode == 0)
        #expect(result.stdout == cli.settings.exportEngine(for: trace).aiBundle(for: trace).printed)
    }

    @Test func detailPicksTheTokenBudget() async throws {
        let cli = try CLIHarness()
        let id = try await cli.analyzeFixture()
        let trace = try await cli.trace(id)
        var engine = cli.settings.exportEngine(for: trace)
        engine.options.detail = .compact

        let result = await cli.run("export", id, "--detail", "compact")

        #expect(result.exitCode == 0)
        #expect(result.stdout == engine.aiBundle(for: trace).printed)
    }

    @Test func jsonMatchesTheDigest() async throws {
        let cli = try CLIHarness()
        let id = try await cli.analyzeFixture()
        let trace = try await cli.trace(id)

        let result = await cli.run("export", id, "--json")

        #expect(result.exitCode == 0)
        let digest = try cli.settings.exportEngine(for: trace).digestJSON(for: trace)
        #expect(result.stdout == String(decoding: digest, as: UTF8.self).printed)
        #expect(try result.json()["schemaVersion"] as? String == "1.0")
    }

    @Test func insideAGitRepoAttachesSnippetsAndSanitizesPathsPerSettings() async throws {
        let cli = try CLIHarness()
        let id = try await cli.analyzeFixture()
        try cli.makeGitRepo()

        let export = await cli.run("export", id)
        let digest = try await cli.run("export", id, "--json").json()

        #expect(export.stdout.contains("## Source Context"))
        #expect(export.stdout.contains("`Sources/HitchyCartApp.swift:126` (MT-JSON-DECODE)"))
        // The trace sits inside the Source Root, so its path becomes repo-relative.
        #expect(digest["tracePath"] as? String == "Checkout.trace")
        #expect(cli.settings.repoRoots.count == 1)

        var settings = cli.settings
        settings.export.sanitizePaths = false
        try settings.save(to: cli.paths)
        let unsanitized = try await cli.run("export", id, "--json").json()
        #expect(unsanitized["tracePath"] as? String == cli.workingDirectory.appendingPathComponent("Checkout.trace").standardizedFileURL.path)
    }

    @Test func settingsCanTurnSnippetsOff() async throws {
        let cli = try CLIHarness()
        let id = try await cli.analyzeFixture()
        try cli.makeGitRepo()
        var settings = cli.settings
        settings.export.includeSourceSnippets = false
        try settings.save(to: cli.paths)

        let result = await cli.run("export", id)

        #expect(result.exitCode == 0)
        #expect(!result.stdout.contains("## Source Context"))
    }

    @Test func unknownResultFailsWithResultNotFound() async throws {
        let cli = try CLIHarness()

        let result = await cli.run("export", "res_19990101_001", "--json")

        #expect(result.exitCode == 3)
        #expect(result.stdout.isEmpty)
    }

    @Test func hasHelp() async throws {
        let cli = try CLIHarness()

        let result = await cli.run("export", "--help")

        #expect(result.exitCode == 0)
        for text in ["USAGE: tracelens export", "--detail", "--repo", "--json"] {
            #expect(result.stdout.contains(text))
        }
    }
}

@Suite("Source Root detection")
struct SourceRootDetectorTests {
    @Test func findsTheNearestEnclosingRepository() throws {
        let base = FileManager.default.temporaryDirectory.appendingPathComponent("tracelens-git-\(UUID().uuidString)")
        defer { try? FileManager.default.removeItem(at: base) }
        let nested = base.appendingPathComponent("repo/App/Sources", isDirectory: true)
        try FileManager.default.createDirectory(at: nested, withIntermediateDirectories: true)
        #expect(SourceRootDetector.enclosingGitRepository(of: nested) == nil)

        // A linked worktree's `.git` is a file.
        FileManager.default.createFile(atPath: base.appendingPathComponent("repo/.git").path, contents: Data("gitdir: x".utf8))
        #expect(SourceRootDetector.enclosingGitRepository(of: nested)?.path == base.appendingPathComponent("repo").standardizedFileURL.path)
    }
}
