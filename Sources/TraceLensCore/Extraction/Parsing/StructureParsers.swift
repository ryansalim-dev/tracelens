import Foundation

/// A parsed `xctrace toc --format markdown`.
public struct TraceTOC: Sendable, Codable, Hashable {
    public struct Detail: Sendable, Codable, Hashable {
        public var kind: String      // calltree, summary, list, graph
        public var name: String
        public var schema: String?
        public var focusDestinations: [Detail]
    }

    public struct Track: Sendable, Codable, Hashable {
        public var title: String
        public var details: [Detail]

        public func detail(named name: String) -> Detail? { details.first { $0.name == name } }
        public func hasDetail(schema: String) -> Bool { details.contains { $0.schema == schema } }
    }

    public var instrumentTracks: [Track]
    public var dynamicTrackPrototypes: [Track]

    public func instrument(_ title: String) -> Track? { instrumentTracks.first { $0.title == title } }
    public func prototype(_ title: String) -> Track? { dynamicTrackPrototypes.first { $0.title == title } }

    /// Derives what TraceLens can analyze from the instrument tracks present.
    public var capabilities: TraceCapabilities {
        var caps = TraceCapabilities()
        let titles = instrumentTracks.map(\.title)
        caps.instrumentTracks = titles
        let schemas = Set(instrumentTracks.flatMap { $0.details.compactMap(\.schema) })
        caps.hasTimeProfiler = schemas.contains("time-profile")
        caps.hasHangs = schemas.contains("potential-hangs")
        caps.hasHitches = titles.contains { $0.localizedCaseInsensitiveContains("hitch") }
        caps.hasSwiftUI = schemas.contains("swiftui-updates")
        caps.hasSwiftConcurrency = schemas.contains("SwiftTaskStateTable") || titles.contains("Swift Tasks")
        caps.hasSystemCalls = schemas.contains("syscall")
        let known: Set<String> = [
            "Time Profiler", "Hangs", "Hitches", "Animation Hitches", "SwiftUI", "Swift Tasks", "Swift Actors",
            "Points of Interest", "Thermal State", "System Call Trace", "Thread Activity", "CPU Profiler",
        ]
        caps.unsupportedTracks = titles.filter { !known.contains($0) }
        return caps
    }

    public static func parse(_ text: String) -> TraceTOC {
        var instrument: [Track] = []
        var dynamic: [Track] = []
        var inDynamic = false
        var current: Track?

        func flush() {
            guard let track = current else { return }
            if inDynamic { dynamic.append(track) } else { instrument.append(track) }
            current = nil
        }

        for line in text.split(separator: "\n", omittingEmptySubsequences: false) {
            if line.hasPrefix("# ") {
                flush()
                inDynamic = line.localizedCaseInsensitiveContains("dynamic")
            } else if line.hasPrefix("## ") {
                flush()
                current = Track(title: String(line.dropFirst(3)).trimmingCharacters(in: .whitespaces), details: [])
            } else if line.hasPrefix("- "), current != nil {
                if let detail = parseDetail(line.dropFirst(2)) { current!.details.append(detail) }
            } else if line.hasPrefix("  - focus: "), current != nil, !current!.details.isEmpty {
                if let detail = parseDetail(line.dropFirst("  - focus: ".count)) {
                    current!.details[current!.details.count - 1].focusDestinations.append(detail)
                }
            }
        }
        flush()
        return TraceTOC(instrumentTracks: instrument, dynamicTrackPrototypes: dynamic)
    }

    /// Parses `[calltree] Profile (schema: time-profile)`.
    static func parseDetail(_ text: Substring) -> Detail? {
        guard text.hasPrefix("["), let close = text.firstIndex(of: "]") else { return nil }
        let kind = String(text[text.index(after: text.startIndex)..<close])
        var rest = text[text.index(after: close)...].trimmingCharacters(in: .whitespaces)
        var schema: String?
        if let range = rest.range(of: " (schema: ", options: .backwards), rest.hasSuffix(")") {
            schema = String(rest[range.upperBound..<rest.index(before: rest.endIndex)])
            rest = String(rest[..<range.lowerBound])
        }
        return Detail(kind: kind, name: rest, schema: schema, focusDestinations: [])
    }
}

public enum TraceListParsers {
    /// Parses `xctrace list runs`: lines like `[1] Checkout Flow`.
    public static func runs(_ text: String) -> [TraceRun] {
        text.split(separator: "\n").compactMap { line in
            let trimmed = line.trimmingCharacters(in: .whitespaces)
            guard trimmed.hasPrefix("["), let close = trimmed.firstIndex(of: "]"),
                  let number = Int(trimmed[trimmed.index(after: trimmed.startIndex)..<close]) else { return nil }
            let name = trimmed[trimmed.index(after: close)...].trimmingCharacters(in: .whitespaces)
            return TraceRun(number: number, name: name.isEmpty ? "Run \(number)" : name)
        }
    }

    /// Parses `xctrace list tracks --type <prototype>`: one concrete track path per line.
    public static func tracks(_ text: String) -> [String] {
        text.split(separator: "\n")
            .map { $0.trimmingCharacters(in: .whitespaces) }
            .filter { !$0.isEmpty && !$0.hasPrefix("No ") }
    }

    /// Parses `<binary id=... name=... UUID=... path=.../>` elements from `xctrace export` XML.
    public static func binaryImages(_ xml: String) -> [BinaryImage] {
        var images: [String: BinaryImage] = [:]
        let pattern = Pattern(#"<binary id="\d+"([^>]*)/?>"#)
        for match in pattern.allMatches(in: xml) {
            let attrs = match[1] ?? ""
            func attr(_ name: String) -> String? {
                guard let range = attrs.range(of: " \(name)=\"") else { return nil }
                let tail = attrs[range.upperBound...]
                guard let end = tail.firstIndex(of: "\"") else { return nil }
                return xmlUnescape(String(tail[..<end]))
            }
            guard let name = attr("name"), let uuid = attr("UUID") else { continue }
            images[uuid] = BinaryImage(name: name, uuid: uuid, path: attr("path") ?? "", arch: attr("arch"))
        }
        return images.values.sorted { $0.name < $1.name }
    }

    static func xmlUnescape(_ s: String) -> String {
        s.replacingOccurrences(of: "&quot;", with: "\"")
            .replacingOccurrences(of: "&apos;", with: "'")
            .replacingOccurrences(of: "&lt;", with: "<")
            .replacingOccurrences(of: "&gt;", with: ">")
            .replacingOccurrences(of: "&amp;", with: "&")
    }
}

/// One row of the `Hangs` list detail.
public struct HangListRow: Sendable, Hashable {
    public var startNs: UInt64
    public var durationMs: Double
    public var process: String
    public var thread: String
    public var hangType: String
}

public enum IntervalListParser {
    /// Parses `xctrace show --track Hangs --list Hangs --format markdown`.
    public static func hangs(_ text: String) -> [HangListRow] {
        guard let table = MarkdownTable.parse(text) else { return [] }
        let start = table.columnIndex("Start")
        let duration = table.columnIndex("Duration")
        let process = table.columnIndex("Process")
        let thread = table.columnIndex("Thread")
        let type = table.columnIndex("Hang Type")
        return table.rows.compactMap { row in
            guard let start, let duration, start < row.count, duration < row.count,
                  let ns = XCTraceValues.timestampNs(row[start]),
                  let ms = XCTraceValues.durationMs(row[duration]) else { return nil }
            func cell(_ i: Int?) -> String { i.flatMap { $0 < row.count ? row[$0] : nil } ?? "" }
            return HangListRow(startNs: ns, durationMs: ms, process: cell(process), thread: cell(thread), hangType: cell(type))
        }
    }
}
