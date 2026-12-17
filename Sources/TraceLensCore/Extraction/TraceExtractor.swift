import Foundation

/// Options for a call tree query.
public struct CallTreeQuery: Sendable, Hashable {
    public var track: String
    public var detail: String = "Profile"
    public var run: Int = 1
    public var timeStartNs: UInt64?
    public var durationNs: UInt64?
    public var functions: [String] = []
    public var includeSourceInfo = true

    public init(track: String, detail: String = "Profile", run: Int = 1, timeStartNs: UInt64? = nil,
                durationNs: UInt64? = nil, functions: [String] = [], includeSourceInfo: Bool = true) {
        self.track = track
        self.detail = detail
        self.run = run
        self.timeStartNs = timeStartNs
        self.durationNs = durationNs
        self.functions = functions
        self.includeSourceInfo = includeSourceInfo
    }
}

/// Reads the parts of a `.trace` TraceLens needs. `XCTrace27Extractor` implements it with
/// `xcrun xctrace`; tests use fixture-backed implementations.
public protocol TraceExtractor: Sendable {
    func runs(trace: URL) async throws -> [TraceRun]
    func runInfo(trace: URL) async throws -> [TraceRunInfo]
    func tableOfContents(trace: URL, run: Int) async throws -> (toc: TraceTOC, raw: String)
    func tracks(trace: URL, run: Int, type: String) async throws -> [String]
    func callTree(trace: URL, query: CallTreeQuery) async throws -> CallTreeNode?
    func triageHangs(trace: URL, run: Int, process: ProcessTrack) async throws -> TriageReport
    func hangList(trace: URL, run: Int) async throws -> [HangListRow]
    func binaryImages(trace: URL, run: Int) async throws -> [BinaryImage]
    /// The average CPU usage of a track (process or thread) in the given window, 0–100 per core.
    func averageCPUUsage(trace: URL, run: Int, track: String, timeStartNs: UInt64?, durationNs: UInt64?) async throws -> Double?
    func symbolicate(trace: URL, output: URL, dsym: URL?) async throws -> String
}

public enum TraceExtractionError: Error, LocalizedError, Sendable {
    case notATrace(String)
    case noRuns
    case noProcess

    public var errorDescription: String? {
        switch self {
        case .notATrace(let path): "\(path) is not a readable .trace bundle."
        case .noRuns: "The trace has no runs."
        case .noProcess: "No target process was found in the trace."
        }
    }
}

/// `xcrun xctrace` (Xcode 27+) backed extractor.
public struct XCTrace27Extractor: TraceExtractor {
    public var runner: SubprocessRunning

    public init(runner: SubprocessRunning = ProcessSubprocessRunner()) {
        self.runner = runner
    }

    private func xctrace(_ args: [String]) async throws -> String {
        try await runner.xcrun(["xctrace"] + args).stdoutString
    }

    public func runs(trace: URL) async throws -> [TraceRun] {
        let runs = TraceListParsers.runs(try await xctrace(["list", "runs", "--input", trace.path]))
        guard !runs.isEmpty else { throw TraceExtractionError.noRuns }
        return runs
    }

    public func runInfo(trace: URL) async throws -> [TraceRunInfo] {
        RunInfoParser.parse(try await xctrace(["export", "--input", trace.path, "--toc"]))
    }

    public func tableOfContents(trace: URL, run: Int) async throws -> (toc: TraceTOC, raw: String) {
        let raw = try await xctrace(["toc", "--input", trace.path, "--run", "\(run)", "--format", "markdown"])
        return (TraceTOC.parse(raw), raw)
    }

    public func tracks(trace: URL, run: Int, type: String) async throws -> [String] {
        TraceListParsers.tracks(try await xctrace(["list", "tracks", "--input", trace.path, "--run", "\(run)", "--type", type]))
    }

    public func callTree(trace: URL, query: CallTreeQuery) async throws -> CallTreeNode? {
        var args = ["show", "--input", trace.path, "--run", "\(query.run)", "--track", query.track,
                    "--calltree", query.detail, "--format", "markdown", "--arrange-columns", "Library Name|..."]
        if query.includeSourceInfo { args.append("--include-source-info") }
        if let start = query.timeStartNs { args += ["--time-start", XCTraceValues.nsArgument(start)] }
        if let duration = query.durationNs { args += ["--duration", XCTraceValues.nsArgument(max(duration, 1))] }
        for function in query.functions { args += ["--function", function] }
        let text = try await xctrace(args)
        return await LargeStack.run { CallTreeMarkdownParser.parse(text)?.first }
    }

    public func triageHangs(trace: URL, run: Int, process: ProcessTrack) async throws -> TriageReport {
        let processArg = process.pid.map(String.init) ?? process.name
        let raw = try await xctrace(["triage", "--input", trace.path, "--run", "\(run)", "--process", processArg,
                                     "--style", "hangs", "--limit", "none", "--format", "markdown"])
        return await LargeStack.run { TriageMarkdownParser.parse(raw) }
    }

    public func hangList(trace: URL, run: Int) async throws -> [HangListRow] {
        IntervalListParser.hangs(try await xctrace(["show", "--input", trace.path, "--run", "\(run)", "--track", "Hangs",
                                                    "--list", "Hangs", "--format", "markdown"]))
    }

    public func binaryImages(trace: URL, run: Int) async throws -> [BinaryImage] {
        let xml = try await xctrace(["export", "--input", trace.path, "--xpath",
                                     "/trace-toc/run[@number=\"\(run)\"]/data/table[@schema=\"time-profile\"]"])
        return TraceListParsers.binaryImages(xml)
    }

    public func averageCPUUsage(trace: URL, run: Int, track: String, timeStartNs: UInt64?, durationNs: UInt64?) async throws -> Double? {
        var args = ["show", "--input", trace.path, "--run", "\(run)", "--track", track, "--summary", "Summary: CPU Usage"]
        if let timeStartNs { args += ["--time-start", XCTraceValues.nsArgument(timeStartNs)] }
        if let durationNs { args += ["--duration", XCTraceValues.nsArgument(max(durationNs, 1))] }
        return FixedWidthSummary.parse(try await xctrace(args))?.rows.first?.percent("Avg CPU Usage")
    }

    public func symbolicate(trace: URL, output: URL, dsym: URL?) async throws -> String {
        var args = ["symbolicate", "--input", trace.path, "--output", output.path]
        if let dsym { args += ["--dsym", dsym.path] }
        let result = try await runner.run("/usr/bin/xcrun", ["xctrace"] + args, timeout: .seconds(900))
        let output = result.combinedOutput
        if result.exitCode != 0 && !output.contains("Output file saved") {
            throw SubprocessError.nonZeroExit(command: "xctrace symbolicate", code: result.exitCode, output: output)
        }
        return output
    }
}
