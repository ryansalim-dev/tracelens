import Foundation

public struct ExportOptions: Sendable, Codable, Hashable {
    public enum Detail: String, Sendable, Codable, CaseIterable, Hashable {
        case compact, standard, detailed

        /// Approximate token budget for the whole-trace AI bundle.
        public var tokenBudget: Int {
            switch self {
            case .compact: 4_000
            case .standard: 6_000
            case .detailed: 8_000
            }
        }
    }

    public var sanitizePaths: Bool = true
    public var includeSourceSnippets: Bool = true
    public var detail: Detail = .standard
    public var snippetRadius: Int = 6

    public init(sanitizePaths: Bool = true, includeSourceSnippets: Bool = true, detail: Detail = .standard, snippetRadius: Int = 6) {
        self.sanitizePaths = sanitizePaths
        self.includeSourceSnippets = includeSourceSnippets
        self.detail = detail
        self.snippetRadius = snippetRadius
    }
}

/// Builds per-finding investigation prompts, the whole-trace AI bundle, and the JSON digest.
public struct PromptAndExportEngine: Sendable {
    public var options: ExportOptions
    public var repoResolver: RepoSourceResolver?

    public init(options: ExportOptions = .init(), repoResolver: RepoSourceResolver? = nil) {
        self.options = options
        self.repoResolver = repoResolver
    }

    var sanitizer: PathSanitizer {
        PathSanitizer(enabled: options.sanitizePaths, repoRoot: repoResolver?.repoRoot.path)
    }

    // MARK: - Per-finding prompt

    public func prompt(for finding: RankedFinding, in trace: AnalyzedTrace) -> String {
        let rank = (trace.findings.firstIndex { $0.id == finding.id } ?? 0) + 1
        let process = trace.scope.processTitle.map { ProcessTrack(title: $0).name } ?? "unknown process"
        let runName = trace.runs.first { $0.number == trace.scope.runNumber }?.name

        var out = "# Performance Investigation: [\(finding.ruleID)] \(finding.title)\n\n"
        out += "## Measured Impact\n"
        out += "- **Severity:** \(finding.severity.displayName) (Rank #\(rank) of \(trace.findings.count) findings)\n"
        out += "- **Impact:** \(finding.impactSummary)\n"
        var recording = "\"\(trace.label)\" (\(Formatting.number(trace.metrics.durationSeconds))s, Process: \(process), Run #\(trace.scope.runNumber)"
        if let runName, runName != trace.label { recording += " \"\(runName)\"" }
        recording += ")"
        out += "- **Recording:** \(recording)\n"
        let linked = trace.hangs.filter { finding.linkedIncidentIDs.contains($0.id) }
        if !linked.isEmpty {
            let list = linked.prefix(5).map { "\(Formatting.ms($0.durationMs)) \($0.hangType.lowercased()) at \(Formatting.number(Double($0.startNs) / 1e9, decimals: 2))s (\($0.kind.rawValue))" }
            out += "- **Linked hangs:** \(list.joined(separator: "; "))\n"
            if let calls = linked.first?.blockingCalls.first, linked.first?.kind != .busy {
                out += "- **Main thread was waiting in:** `\(calls.name)` for \(Formatting.ms(calls.totalMs))\n"
            }
        }
        out += "\n## What TraceLens Detected\n\(finding.explanation)\n"

        if let stack = finding.representativeStacks.first, !stack.isEmpty {
            out += "\n## Evidence (Representative Pruned Stack)\n"
            out += formatStack(stack)
        }

        if options.includeSourceSnippets, let resolver = repoResolver,
           let location = finding.triggerAppFrame?.sourceLocation ?? finding.representativeStacks.first?.first(where: { $0.tier == .app && $0.sourceLocation != nil })?.sourceLocation,
           let snippet = resolver.snippet(for: location, radius: options.snippetRadius) {
            out += "\n## Source Context (`\(snippet.relativePath):\(snippet.focusLine)`)\n```swift\n\(snippet.markdown)```\n"
        }

        if !finding.sourceSearchTerms.isEmpty {
            out += "\n## Source Search Terms\n"
            for term in finding.sourceSearchTerms { out += "- `\(term)`\n" }
        }

        out += "\n## Suggested Direction (verify first)\n\(finding.recommendation)\n"
        out += "\n## Investigation Instructions\n"
        out += "1. Locate the symbol(s) above in the repository using the search terms and file hints.\n"
        out += "2. Verify in code whether this work actually executes on `@MainActor` / the main thread and trace why it is triggered during \"\(trace.label)\".\n"
        out += "3. Do NOT guess or apply speculative refactors. Confirm the root cause first, propose the minimal safe fix, and note any thread-safety implications.\n"
        out += "4. After the fix, re-record the same flow and compare before/after to confirm the improvement.\n"
        return sanitizer.text(out)
    }

    /// Formats a stack as numbered app frames with collapsed system runs, always keeping the
    /// first system frame after app code (the API being called) and the leaf.
    public func formatStack(_ stack: [CallTreeNode], maxLines: Int = 14) -> String {
        var lines: [String] = []
        var number = 1
        var collapsed = 0
        var collapsedTier: FrameTier = .system
        func flush() {
            if collapsed > 0 {
                lines.append("   ... (+\(collapsed) \(collapsedTier == .unsymbolicated ? "unsymbolicated" : "system or generated") frame\(collapsed == 1 ? "" : "s"))")
                collapsed = 0
            }
        }
        for (index, frame) in stack.enumerated() {
            let isLeaf = index == stack.count - 1
            let meaningfulApp = frame.tier == .app && !HeuristicsEngine.isCompilerGenerated(frame.symbolName)
            let previousIsApp = index > 0 && stack[index - 1].tier == .app && !HeuristicsEngine.isCompilerGenerated(stack[index - 1].symbolName)
            let keep = meaningfulApp || frame.tier == .thirdParty || isLeaf || (previousIsApp && frame.tier == .system)
            if !keep {
                if collapsed == 0 { collapsedTier = frame.tier == .app ? .system : frame.tier }
                collapsed += 1
                continue
            }
            flush()
            var line = "\(number). [\(frame.tier.displayName)] \(frame.symbolName)"
            if frame.tier == .thirdParty || (frame.tier == .system && !frame.moduleName.isEmpty) { line += " (\(frame.moduleName))" }
            if let location = frame.sourceLocation, location.line > 0 {
                line += " — \(sanitizer.path(location.path).split(separator: "/").suffix(2).joined(separator: "/")):\(location.line)"
            } else if let location = frame.sourceLocation {
                line += " — \(location.fileName)"
            }
            if isLeaf {
                line += " (Leaf work: \(Formatting.ms(max(frame.selfTimeMs, frame.totalTimeMs))))"
            } else if frame.tier == .app {
                line += " (Self: \(Formatting.ms(frame.selfTimeMs)), Total: \(Formatting.ms(frame.totalTimeMs)))"
            }
            lines.append(line)
            number += 1
        }
        flush()
        if lines.count > maxLines {
            let head = lines.prefix(maxLines / 2)
            let tail = lines.suffix(maxLines / 2)
            lines = Array(head) + ["   ... (\(lines.count - maxLines) more lines)"] + Array(tail)
        }
        return lines.joined(separator: "\n") + "\n"
    }

    // MARK: - Whole-trace AI bundle

    public func aiBundle(for trace: AnalyzedTrace) -> String {
        let budgetChars = options.detail.tokenBudget * 4
        var sections: [String] = []
        let process = trace.scope.processTitle.map { ProcessTrack(title: $0).name } ?? "unknown"

        var header = "# TraceLens Performance Report: \"\(trace.label)\"\n\n"
        header += "- **Verdict:** \(trace.verdict.level.displayName.uppercased()) — \(trace.verdict.summary)\n"
        header += "- **Process:** \(process) · Run #\(trace.scope.runNumber) · \(Formatting.number(trace.metrics.durationSeconds))s analyzed\n"
        header += "- **Pillars:** \(trace.capabilities.analyzedPillars.map(\.displayName).joined(separator: ", "))\n"
        let m = trace.metrics
        header += "- **Main thread busy:** \(Formatting.percent(m.mainThreadCPUPercent)) · **Hangs:** \(m.hangCount) (worst \(Formatting.ms(m.worstHangMs)), total \(Formatting.ms(m.totalHangMs)))\n"
        if !trace.banners.isEmpty {
            header += "- **Notes:** " + trace.banners.map(\.message).joined(separator: " ") + "\n"
        }
        sections.append(header)

        if !trace.findings.isEmpty {
            var findings = "\n## Impact-Ranked Findings\n"
            let limit = options.detail == .compact ? 5 : (options.detail == .standard ? 8 : 12)
            for (index, finding) in trace.findings.prefix(limit).enumerated() {
                findings += "\n### #\(index + 1) [\(finding.severity.displayName.uppercased()) · \(finding.ruleID)] \(finding.title)\n"
                findings += "- Impact: \(finding.impactSummary)\n"
                if !finding.sourceSearchTerms.isEmpty {
                    findings += "- Search: " + finding.sourceSearchTerms.prefix(6).map { "`\($0)`" }.joined(separator: ", ") + "\n"
                }
                findings += "- Fix direction: \(finding.recommendation)\n"
                if let stack = finding.representativeStacks.first, options.detail != .compact || index < 3 {
                    findings += "\n" + formatStack(stack, maxLines: options.detail == .detailed ? 14 : 8)
                }
            }
            sections.append(findings)
        }

        let appHotspots = trace.hotspots.filter { $0.tier == .app }.prefix(8)
        let callerHotspots = trace.hotspots.filter { $0.tier != .app && $0.topAppCaller != nil }.prefix(8)
        if !appHotspots.isEmpty || !callerHotspots.isEmpty {
            var hot = "\n## Inverted Hotspots (self time)\n"
            for h in appHotspots {
                hot += "- [App] \(Formatting.shortSymbol(h.symbolName)) — \(Formatting.ms(h.selfTimeMs)) (\(Formatting.percent(h.selfPercent)))\n"
            }
            for h in callerHotspots {
                hot += "- [\(h.tier.displayName)] \(Formatting.shortSymbol(h.symbolName)) (\(h.moduleName)) — \(Formatting.ms(h.selfTimeMs)), called from \(Formatting.shortSymbol(h.topAppCaller!.symbolName))\n"
            }
            sections.append(hot)
        }

        if !trace.hangs.isEmpty {
            var hangs = "\n## Worst Hangs\n"
            for hang in trace.hangs.sorted(by: { $0.durationMs > $1.durationMs }).prefix(8) {
                hangs += "- \(hang.headline) at \(Formatting.number(Double(hang.startNs) / 1e9, decimals: 2))s"
                if !hang.detectedCategories.isEmpty { hangs += " [\(hang.detectedCategories.joined(separator: ", "))]" }
                hangs += "\n"
            }
            sections.append(hangs)
        }

        if options.includeSourceSnippets, let resolver = repoResolver {
            var snippets = "\n## Source Context\n"
            var any = false
            for finding in trace.findings.prefix(3) {
                guard let location = finding.triggerAppFrame?.sourceLocation, let snippet = resolver.snippet(for: location, radius: options.snippetRadius) else { continue }
                snippets += "\n`\(snippet.relativePath):\(snippet.focusLine)` (\(finding.ruleID))\n```swift\n\(snippet.markdown)```\n"
                any = true
            }
            if any { sections.append(snippets) }
        }

        sections.append("\n## How To Use\nVerify each finding in source before changing code. Fix the top finding first, re-record the same flow, and compare before/after.\n")

        // Deterministic truncation: keep sections in priority order until the budget is used.
        var out = ""
        for section in sections {
            if out.count + section.count > budgetChars {
                let remaining = budgetChars - out.count
                if remaining > 200 {
                    out += String(section.prefix(remaining)) + "\n\n_(truncated to fit the \(options.detail.rawValue) token budget)_\n"
                }
                break
            }
            out += section
        }
        return sanitizer.text(out)
    }

    // MARK: - JSON digest

    /// Versioned machine-readable digest (`trace-digest.json`), path-sanitized.
    public func digestJSON(for trace: AnalyzedTrace) throws -> Data {
        var copy = trace
        copy.tracePath = sanitizer.path(trace.tracePath)
        copy.callTree = nil // the full tree is large (and deep); agents use findings and hotspots
        copy.rawTOC = ""
        copy.binaryImages = []
        let encoder = JSONEncoder()
        encoder.outputFormatting = [.prettyPrinted, .sortedKeys, .withoutEscapingSlashes]
        encoder.dateEncodingStrategy = .iso8601
        let data = try encoder.encode(copy)
        return Data(sanitizer.text(String(decoding: data, as: UTF8.self)).utf8)
    }
}
