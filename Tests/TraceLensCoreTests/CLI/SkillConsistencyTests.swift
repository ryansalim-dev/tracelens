import Foundation
import Testing
import TraceLensCLI
@testable import TraceLensCore

/// Verifies that the bundled `SKILL.md` stays in step with the `tracelens` CLI's real command tree.
@Suite("Agent skill consistency")
struct SkillConsistencyTests {
    /// Canonical skill file that `App/project.yml` bundles into `Contents/Resources/skill/tracelens/SKILL.md`.
    static var skillURL: URL {
        URL(fileURLWithPath: #filePath)
            .deletingLastPathComponent() // CLI
            .deletingLastPathComponent() // TraceLensCoreTests
            .deletingLastPathComponent() // Tests
            .deletingLastPathComponent() // repo root
            .appendingPathComponent("Resources/skill/tracelens/SKILL.md")
    }

    @Test func bundledSkillExistsWithModelInvokedFrontmatter() throws {
        let text = try String(contentsOf: Self.skillURL, encoding: .utf8)
        #expect(text.hasPrefix("---\n"))
        let parts = text.components(separatedBy: "\n---\n")
        #expect(parts.count >= 2, "SKILL.md must have YAML frontmatter")
        let frontmatter = parts[0]
        #expect(frontmatter.contains("name: tracelens"))
        #expect(frontmatter.contains("description:"))
        #expect(!frontmatter.contains("disable-model-invocation: true"))
    }

    @Test func everyCommandAndFlagMentionedInSkillExistsInCLICommandTree() async throws {
        let tree = try await CLICommandTree.load()
        let text = try String(contentsOf: Self.skillURL, encoding: .utf8)

        let violations = SkillCLIChecker.validate(markdown: text, against: tree)
        #expect(violations.isEmpty, "Skill/CLI mismatches:\n\(violations.joined(separator: "\n"))")

        // Ensure the skill references the core record -> fix -> verify loop.
        let referenced = SkillCLIChecker.referencedSubcommands(in: text)
        for required in ["targets", "record", "stop", "show", "prompt", "diff"] {
            #expect(referenced.contains(required), "SKILL.md should reference `tracelens \(required)`")
        }

        // SKILL.md states that every command accepts `--json` and `--help`.
        for (command, flags) in tree.subcommands where command != "help" {
            #expect(flags.contains("--json"), "`tracelens \(command)` is missing --json")
            #expect(flags.contains("--help"), "`tracelens \(command)` is missing --help")
        }
    }

    @Test func consistencyCheckFailsIfAMentionedCommandOrFlagIsRemoved() async throws {
        let tree = try await CLICommandTree.load()

        let missingCommand = SkillCLIChecker.validate(
            markdown: "Run `tracelens bogus --json` to check.",
            against: tree)
        #expect(missingCommand.contains { $0.contains("bogus") })

        let missingSubcommandFlag = SkillCLIChecker.validate(
            markdown: "Run `tracelens record --target id --flow checkout --removed-flag`.",
            against: tree)
        #expect(missingSubcommandFlag.contains { $0.contains("--removed-flag") })

        let missingStandaloneFlag = SkillCLIChecker.validate(
            markdown: "Never pass `--made-up-flag` without asking.",
            against: tree)
        #expect(missingStandaloneFlag.contains { $0.contains("--made-up-flag") })

        // Simulating removal of a real command or flag from the command tree also fails validation of SKILL.md.
        let skillText = try String(contentsOf: Self.skillURL, encoding: .utf8)
        var withoutDiff = tree
        withoutDiff.subcommands.removeValue(forKey: "diff")
        #expect(!SkillCLIChecker.validate(markdown: skillText, against: withoutDiff).isEmpty)

        var withoutAllowDevice = tree
        withoutAllowDevice.subcommands["record"]?.remove("--allow-device")
        #expect(!SkillCLIChecker.validate(markdown: skillText, against: withoutAllowDevice).isEmpty)
    }
}

/// The CLI's real command tree, decoded from ArgumentParser's `--experimental-dump-help`.
private struct CLICommandTree {
    var rootFlags: Set<String>
    var subcommands: [String: Set<String>]

    var allFlags: Set<String> {
        subcommands.values.reduce(into: rootFlags) { $0.formUnion($1) }
    }

    static func load() async throws -> CLICommandTree {
        let cli = try CLIHarness()
        let dump = await cli.run("--experimental-dump-help")
        guard dump.exitCode == 0 else {
            throw NSError(domain: "SkillConsistencyTests", code: Int(dump.exitCode),
                          userInfo: [NSLocalizedDescriptionKey: "dump-help failed: \(dump.stderr)"])
        }
        let info = try JSONDecoder().decode(ToolInfo.self, from: Data(dump.stdout.utf8))
        let rootFlags = flags(of: info.command)
        var subs: [String: Set<String>] = [:]
        for sub in info.command.subcommands ?? [] {
            subs[sub.commandName] = flags(of: sub)
        }
        return CLICommandTree(rootFlags: rootFlags, subcommands: subs)
    }

    private static func flags(of command: ToolInfo.Command) -> Set<String> {
        var result: Set<String> = ["-h", "--help"]
        for arg in command.arguments ?? [] {
            for name in arg.names ?? [] {
                switch name.kind {
                case "long": result.insert("--\(name.name)")
                case "short", "longWithSingleDash": result.insert("-\(name.name)")
                default: break
                }
            }
        }
        return result
    }

    private struct ToolInfo: Decodable {
        struct Name: Decodable {
            var kind: String
            var name: String
        }
        struct Argument: Decodable {
            var names: [Name]?
        }
        struct Command: Decodable {
            var commandName: String
            var arguments: [Argument]?
            var subcommands: [Command]?
        }
        var command: Command
    }
}

/// Extracts `tracelens` commands and `--flags` from Markdown and validates them against `CLICommandTree`.
private enum SkillCLIChecker {
    static func referencedSubcommands(in markdown: String) -> Set<String> {
        var found: Set<String> = []
        for tokens in extractInvocations(from: codeSnippets(in: markdown)) {
            guard let first = tokens.first, !first.hasPrefix("-") else { continue }
            found.insert(first)
        }
        return found
    }

    static func validate(markdown: String, against tree: CLICommandTree) -> [String] {
        let snippets = codeSnippets(in: markdown)
        var violations: [String] = []
        for tokens in extractInvocations(from: snippets) {
            guard let first = tokens.first else { continue }
            if first.hasPrefix("-") {
                for token in tokens where isFlag(token) && !tree.rootFlags.contains(token) {
                    violations.append("Unknown root flag `\(token)` in `tracelens \(tokens.joined(separator: " "))`")
                }
                continue
            }
            guard let validFlags = tree.subcommands[first] else {
                violations.append("Unknown subcommand `\(first)` in `tracelens \(tokens.joined(separator: " "))`")
                continue
            }
            for token in tokens.dropFirst() where isFlag(token) && !validFlags.contains(token) {
                violations.append("Unknown flag `\(token)` on `tracelens \(first)`")
            }
        }

        // Also validate any `--flag` mentioned inside non-`tracelens` code spans (e.g. `--allow-device`, `--json`).
        for snippet in snippets where !isTracelensInvocation(snippet) {
            for raw in snippet.split(whereSeparator: \.isWhitespace) {
                let token = cleanToken(String(raw))
                if token.hasPrefix("--"), token.count > 2, !tree.allFlags.contains(token) {
                    violations.append("Unknown standalone flag `\(token)`")
                }
            }
        }
        return violations
    }

    private static func isTracelensInvocation(_ snippet: String) -> Bool {
        snippet == "tracelens" || snippet.hasPrefix("tracelens ")
    }

    private static func codeSnippets(in markdown: String) -> [String] {
        var snippets: [String] = []
        var inFence = false
        for line in markdown.components(separatedBy: .newlines) {
            let trimmed = line.trimmingCharacters(in: .whitespaces)
            if trimmed.hasPrefix("```") {
                inFence.toggle()
                continue
            }
            if inFence {
                if !trimmed.isEmpty { snippets.append(trimmed) }
            } else {
                for match in line.matches(of: /`([^`]+)`/) {
                    snippets.append(String(match.1).trimmingCharacters(in: .whitespaces))
                }
            }
        }
        return snippets
    }

    private static func extractInvocations(from snippets: [String]) -> [[String]] {
        snippets.compactMap { snippet in
            guard isTracelensInvocation(snippet) else { return nil }
            let tokens = snippet
                .dropFirst("tracelens".count)
                .split(whereSeparator: { $0.isWhitespace })
                .map { cleanToken(String($0)) }
                .filter { !$0.isEmpty }
            return tokens.isEmpty ? nil : tokens
        }
    }

    private static func cleanToken(_ token: String) -> String {
        var t = token
        while t.hasPrefix("[") || t.hasPrefix("(") { t.removeFirst() }
        while t.hasSuffix("]") || t.hasSuffix(")") || t.hasSuffix(",") || t.hasSuffix(".") || t.hasSuffix(";") {
            t.removeLast()
        }
        return t
    }

    private static func isFlag(_ token: String) -> Bool {
        if token == "--" || token == "-" { return false }
        return token.hasPrefix("--") || (token.hasPrefix("-") && token.count == 2 && token.last!.isLetter)
    }
}
