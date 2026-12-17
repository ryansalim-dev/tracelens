import Foundation

/// Parses the value formats `xctrace` prints.
///
/// xctrace formats some numbers with the user's locale and some without. On an `en_ID` Mac, for
/// example, durations print as `711.51 ms`, percentages as `100,0%`, and counts as `6.630`
/// (meaning 6630). These parsers accept both separators so analysis never depends on locale.
public enum XCTraceValues {
    /// Parses a duration such as `711.51 ms`, `2.98 s`, `1.02 min`, `666 ns`, `4.29 µs`.
    /// Returns milliseconds, or nil for `–`, `n/a`, empty, or unparseable values.
    public static func durationMs(_ raw: some StringProtocol) -> Double? {
        let text = raw.trimmingCharacters(in: .whitespaces)
        guard !text.isEmpty, text != "–", text != "-", text.lowercased() != "n/a" else { return nil }
        let parts = text.split(separator: " ", omittingEmptySubsequences: true)
        guard parts.count >= 2, let value = decimal(parts[0]) else {
            if let only = parts.first, let value = decimal(only) { return value } // bare number: assume ms
            return nil
        }
        let unit = parts[1]
        let factor: Double
        switch unit {
        case "ns": factor = 1e-6
        case "µs", "us", "μs": factor = 1e-3
        case "ms": factor = 1
        case "s": factor = 1_000
        case "min": factor = 60_000
        case "h", "hr": factor = 3_600_000
        default: return nil
        }
        return value * factor
    }

    /// Parses a percentage such as `100,0%`, ` 2,8%`, `9.2%`. Returns 0–100, or nil for `NaN%`.
    public static func percent(_ raw: some StringProtocol) -> Double? {
        var text = raw.trimmingCharacters(in: .whitespaces)
        guard text.hasSuffix("%") else { return nil }
        text.removeLast()
        guard text.lowercased() != "nan" else { return nil }
        return Double(text.replacingOccurrences(of: ",", with: "."))
    }

    /// Parses an integer count that may carry locale grouping, e.g. `6.630`, `16,828`, `1 234`.
    public static func count(_ raw: some StringProtocol) -> Int? {
        let digits = String(raw).filter(\.isNumber)
        guard !digits.isEmpty else { return nil }
        return Int(digits)
    }

    /// Parses a decimal number in which either `.` or `,` may be the decimal separator.
    ///
    /// A single separator followed by exactly three digits (e.g. `1.234`) is treated as grouping
    /// because xctrace prints fractional values with one or two decimals.
    public static func decimal(_ raw: some StringProtocol) -> Double? {
        let text = String(raw).trimmingCharacters(in: .whitespaces).replacingOccurrences(of: "\u{00A0}", with: "")
        guard !text.isEmpty else { return nil }
        let separators = text.filter { $0 == "." || $0 == "," }
        if separators.isEmpty { return Double(text) }
        if let lastSep = text.lastIndex(where: { $0 == "." || $0 == "," }) {
            let fraction = text[text.index(after: lastSep)...]
            let sepChar = text[lastSep]
            let distinct = Set(separators)
            if distinct.count == 1 && (separators.count > 1 || fraction.count == 3) {
                // Only grouping separators, e.g. "16.828" or "1,234,567".
                return Double(text.replacingOccurrences(of: String(sepChar), with: ""))
            }
            let integerPart = text[..<lastSep].filter(\.isNumber)
            return Double("\(integerPart.isEmpty ? "0" : integerPart).\(fraction)")
        }
        return nil
    }

    /// Splits a call-tree metric cell such as `707.00 ms\t100,0%` into milliseconds and percent.
    public static func weightCell(_ raw: some StringProtocol) -> (ms: Double, percent: Double?) {
        let pieces = raw.split(separator: "\t", maxSplits: 1, omittingEmptySubsequences: false)
        let ms = durationMs(pieces.first ?? "") ?? 0
        let pct = pieces.count > 1 ? percent(pieces[1]) : nil
        return (ms, pct)
    }

    /// Parses a trace timestamp such as `00:05.899.466` (mm:ss.mmm.µµµ) or `01:02:05.899.466`.
    /// Returns nanoseconds since the start of the run.
    public static func timestampNs(_ raw: some StringProtocol) -> UInt64? {
        let text = raw.trimmingCharacters(in: .whitespaces)
        let colonParts = text.split(separator: ":")
        guard let last = colonParts.last else { return nil }
        let secParts = last.split(separator: ".")
        guard let seconds = UInt64(secParts.first ?? "") else { return nil }
        let millis = secParts.count > 1 ? UInt64(secParts[1]) ?? 0 : 0
        let micros = secParts.count > 2 ? UInt64(secParts[2]) ?? 0 : 0
        var totalSeconds = seconds
        let leading = colonParts.dropLast().compactMap { UInt64($0) }
        for (index, value) in leading.reversed().enumerated() {
            totalSeconds += value * (index == 0 ? 60 : 3600)
        }
        return totalSeconds * 1_000_000_000 + millis * 1_000_000 + micros * 1_000
    }

    /// Formats nanoseconds for xctrace `--time-start` / `--duration` (integers only).
    public static func nsArgument(_ ns: UInt64) -> String { "\(ns)ns" }
}

/// Splits a markdown table emitted by xctrace (`--format markdown`).
public struct MarkdownTable: Sendable {
    public var header: [String]
    public var rows: [[String]]

    /// Parses the first table in `text`. The last column absorbs any extra `|` characters, which
    /// keeps C++ symbol names such as `operator|` intact.
    public static func parse(_ text: some StringProtocol) -> MarkdownTable? {
        var header: [String]?
        var rows: [[String]] = []
        var sawSeparator = false
        for line in text.split(separator: "\n", omittingEmptySubsequences: false) {
            guard line.hasPrefix("|") else {
                if header != nil && sawSeparator { break }
                continue
            }
            if header == nil {
                header = splitRow(line, columns: nil)
                continue
            }
            if !sawSeparator {
                sawSeparator = true
                if line.hasPrefix("|---") || line.hasPrefix("| ---") { continue }
            }
            rows.append(splitRow(line, columns: header!.count))
        }
        guard let header else { return nil }
        return MarkdownTable(header: header, rows: rows)
    }

    static func splitRow(_ line: some StringProtocol, columns: Int?) -> [String] {
        var body = Substring(line)
        if body.hasPrefix("|") { body = body.dropFirst() }
        if body.hasSuffix("|") { body = body.dropLast() }
        if let columns, columns > 0 {
            let cells = body.split(separator: "|", maxSplits: columns - 1, omittingEmptySubsequences: false)
            return cells.map { String($0) }
        }
        return body.split(separator: "|", omittingEmptySubsequences: false).map { String($0) }
    }

    public func columnIndex(_ name: String) -> Int? {
        header.firstIndex { $0.trimmingCharacters(in: .whitespaces) == name }
    }
}

/// Parses the fixed-width, tree-shaped text summaries xctrace prints for `--summary` details and
/// inside `triage` reports, for example:
///
///     ID         Call / Signature        Count   Duration  ...
///     6675760:0  * All *                    32  682.45 ms  ...
///     2204696:1  ├─ semaphore_wait_trap      1  682.31 ms  ...
public struct FixedWidthSummary: Sendable {
    public struct Row: Sendable {
        public var id: String?
        public var depth: Int
        public var name: String
        /// Raw value strings keyed by column title.
        public var values: [String: String]

        public func durationMs(_ column: String) -> Double? { values[column].flatMap(XCTraceValues.durationMs) }
        public func count(_ column: String) -> Int? { values[column].flatMap(XCTraceValues.count) }
        public func percent(_ column: String) -> Double? { values[column].flatMap(XCTraceValues.percent) }
    }

    public var columns: [String]
    public var rows: [Row]

    private static let units: Set<String> = ["ns", "µs", "us", "μs", "ms", "s", "min", "h", "B", "KiB", "MiB", "GiB", "KB", "MB", "GB"]

    /// Parses a summary block. The first non-empty line must be the header.
    public static func parse(_ text: some StringProtocol) -> FixedWidthSummary? {
        let lines = text.split(separator: "\n", omittingEmptySubsequences: true)
        guard let headerLine = lines.first(where: { !$0.trimmingCharacters(in: .whitespaces).isEmpty }) else { return nil }
        let headerCols = headerLine
            .components(separatedBy: "  ")
            .map { $0.trimmingCharacters(in: .whitespaces) }
            .filter { !$0.isEmpty }
        guard headerCols.count >= 2 else { return nil }
        let hasID = headerCols.first == "ID"
        let nameColumn = hasID ? 1 : 0
        let valueColumns = Array(headerCols[(nameColumn + 1)...])

        var rows: [Row] = []
        for line in lines.drop(while: { $0 != headerLine }).dropFirst() {
            if line.hasPrefix("Run `") || line.hasPrefix("This detail") || line.hasPrefix("  [") { break }
            var rest = Substring(line)
            var id: String?
            if hasID {
                let trimmed = rest.drop(while: { $0 == " " })
                guard let space = trimmed.firstIndex(of: " ") else { continue }
                id = String(trimmed[..<space])
                rest = trimmed[space...]
            }
            var tokens = rest.split(separator: " ", omittingEmptySubsequences: true).map(String.init)
            var values: [String] = []
            while values.count < valueColumns.count, let last = tokens.last {
                tokens.removeLast()
                if units.contains(last), let number = tokens.last {
                    tokens.removeLast()
                    values.insert(number + " " + last, at: 0)
                } else {
                    values.insert(last, at: 0)
                }
            }
            guard values.count == valueColumns.count else { continue }
            // Remaining tokens form the tree prefix ("├─ ", "│  └─ ", ...) and the name.
            let treeGlyphs: Set<String> = ["├─", "└─", "│"]
            let name = tokens.drop(while: { treeGlyphs.contains($0) }).joined(separator: " ")
            let lead = rest.drop(while: { $0 == " " })
            let prefix = lead.prefix { $0 == " " || $0 == "│" || $0 == "├" || $0 == "└" || $0 == "─" }
            let depth = prefix.count / 3
            rows.append(Row(id: id, depth: depth, name: name, values: Dictionary(uniqueKeysWithValues: zip(valueColumns, values))))
        }
        return FixedWidthSummary(columns: valueColumns, rows: rows)
    }
}
