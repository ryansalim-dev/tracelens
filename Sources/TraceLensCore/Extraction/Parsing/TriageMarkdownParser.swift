import Foundation

/// A parsed `xctrace triage --style hangs --format markdown` report.
public struct TriageReport: Sendable, Hashable {
    public struct Hang: Sendable, Hashable {
        public var number: Int
        public var startNs: UInt64
        public var durationMs: Double
        public var hangType: String
        public var mainThreadAvgCPUPercent: Double?
        /// Main-thread profile with system libraries flattened, as triage prints it.
        public var profile: CallTreeNode?
        public var systemCalls: [BlockingCall]
    }

    public var traceDurationSeconds: Double?
    public var hangs: [Hang]
}

public enum TriageMarkdownParser {
    public static func parse(_ text: String) -> TriageReport {
        var duration: Double?
        if let line = text.split(separator: "\n").first(where: { $0.hasPrefix("Trace Duration:") }) {
            duration = XCTraceValues.durationMs(line.dropFirst("Trace Duration:".count)).map { $0 / 1000 }
        }

        var hangs: [TriageReport.Hang] = []
        let matches = Pattern(#"={5,}Hang #(\d+)={5,}"#).allRanges(in: text)
        for (index, match) in matches.enumerated() {
            let end = index + 1 < matches.count ? matches[index + 1].whole.lowerBound : text.endIndex
            let section = text[match.whole.upperBound..<end]
            let number = match.groups[1].flatMap { Int($0) } ?? index + 1
            if let hang = parseHang(number: number, section: section) { hangs.append(hang) }
        }
        return TriageReport(traceDurationSeconds: duration, hangs: hangs)
    }

    static func parseHang(number: Int, section: Substring) -> TriageReport.Hang? {
        var start: UInt64?
        var durationMs: Double?
        var type = "Hang"
        for line in section.split(separator: "\n") {
            if line.hasPrefix("Start Time:") { start = XCTraceValues.timestampNs(line.dropFirst("Start Time:".count)) }
            if line.hasPrefix("Duration:") { durationMs = XCTraceValues.durationMs(line.dropFirst("Duration:".count)) }
            if line.hasPrefix("Hang Type:") { type = line.dropFirst("Hang Type:".count).trimmingCharacters(in: .whitespaces) }
        }
        guard let start, let durationMs else { return nil }

        let blocks = subsections(of: section)
        var cpu: Double?
        if let cpuBlock = blocks.first(where: { $0.title.hasPrefix("CPU Usage of Main Thread") }),
           let summary = FixedWidthSummary.parse(cpuBlock.body) {
            cpu = summary.rows.first?.percent("Avg CPU Usage")
        }
        var profile: CallTreeNode?
        if let profileBlock = blocks.first(where: { $0.title.hasPrefix("Profile of Main Thread") }) {
            profile = CallTreeMarkdownParser.parse(profileBlock.body)?.first
        }
        var calls: [BlockingCall] = []
        if let callsBlock = blocks.first(where: { $0.title.hasPrefix("Summary of System Calls") }),
           let summary = FixedWidthSummary.parse(callsBlock.body) {
            calls = summary.rows
                .filter { $0.depth == 1 }
                .compactMap { row in
                    guard let total = row.durationMs("Duration") else { return nil }
                    return BlockingCall(
                        name: row.name, count: row.count("Count") ?? 1,
                        totalMs: total, maxMs: row.durationMs("Max Duration") ?? total)
                }
                .sorted { $0.totalMs > $1.totalMs }
        }
        return TriageReport.Hang(
            number: number, startNs: start, durationMs: durationMs, hangType: type,
            mainThreadAvgCPUPercent: cpu, profile: profile, systemCalls: calls)
    }

    struct Block {
        var title: String
        var body: Substring
    }

    static let blockTitlePrefixes = ["CPU Usage of ", "Profile of ", "Summary of "]

    /// Splits a hang section into titled blocks ("CPU Usage of Main Thread (...)", "Profile of
    /// Main Thread (...):", "Summary of System Calls ..."); each body runs until the next title.
    static func subsections(of section: Substring) -> [Block] {
        let lines = section.split(separator: "\n", omittingEmptySubsequences: false)
        var blocks: [Block] = []
        var titleIndexes: [(Int, String)] = []
        for (i, line) in lines.enumerated() {
            let isTitle = blockTitlePrefixes.contains { line.hasPrefix($0) }
            if isTitle { titleIndexes.append((i, String(line))) }
        }
        for (n, (index, title)) in titleIndexes.enumerated() {
            let endIndex = n + 1 < titleIndexes.count ? titleIndexes[n + 1].0 : lines.count
            let bodyLines = lines[(index + 1)..<endIndex].filter { !$0.hasPrefix("Run `") }
            blocks.append(Block(title: title, body: Substring(bodyLines.joined(separator: "\n"))))
        }
        return blocks
    }
}
