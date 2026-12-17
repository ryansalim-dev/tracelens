import Foundation
import Testing
@testable import TraceLensCore

enum Fixtures {
    static let directory = Bundle.module.resourceURL!.appendingPathComponent("Fixtures/xcode27.2-sim")

    static func text(_ name: String) throws -> String {
        try String(contentsOf: directory.appendingPathComponent(name), encoding: .utf8)
    }
}

@Suite("xctrace value parsing")
struct ValueParsingTests {
    @Test(arguments: [
        ("711.51 ms", 711.51), ("2.98 s", 2980), ("1.02 min", 61_200), ("666 ns", 0.000666),
        ("4.29 µs", 0.00429), ("0 s", 0), ("1,50 s", 1500),
    ])
    func durations(raw: String, expected: Double) {
        #expect(abs((XCTraceValues.durationMs(raw) ?? -1) - expected) < 1e-9)
    }

    @Test func emptyDurations() {
        #expect(XCTraceValues.durationMs("–") == nil)
        #expect(XCTraceValues.durationMs("n/a") == nil)
    }

    @Test func percentsAcceptBothSeparators() {
        #expect(XCTraceValues.percent("100,0%") == 100)
        #expect(XCTraceValues.percent(" 2,8%") == 2.8)
        #expect(XCTraceValues.percent("9.2%") == 9.2)
        #expect(XCTraceValues.percent("NaN%") == nil)
    }

    @Test func countsIgnoreGrouping() {
        #expect(XCTraceValues.count("6.630") == 6630)
        #expect(XCTraceValues.count("16,828") == 16828)
        #expect(XCTraceValues.count("32") == 32)
    }

    @Test func timestamps() {
        #expect(XCTraceValues.timestampNs("00:05.899.466") == 5_899_466_000)
        #expect(XCTraceValues.timestampNs("01:02.000.001") == 62_000_001_000)
    }

    @Test func weightCell() {
        let cell = XCTraceValues.weightCell("707.00 ms\t100,0%")
        #expect(cell.ms == 707)
        #expect(cell.percent == 100)
    }
}

@Suite("Structure parsers against Xcode 27.2 fixtures")
struct StructureParserTests {
    @Test func runs() throws {
        let runs = TraceListParsers.runs(try Fixtures.text("list-runs.txt"))
        #expect(runs == [TraceRun(number: 1, name: "Checkout Flow")])
    }

    @Test func tocCapabilities() throws {
        let toc = TraceTOC.parse(try Fixtures.text("toc.md"))
        let caps = toc.capabilities
        #expect(caps.hasTimeProfiler)
        #expect(caps.hasHangs)
        #expect(caps.hasSystemCalls)
        #expect(caps.hasSwiftConcurrency)
        #expect(!caps.hasHitches)
        #expect(!caps.hasSwiftUI)
        #expect(toc.prototype("Process/Thread") != nil)
        #expect(toc.instrument("Hangs")?.detail(named: "Hangs")?.schema == "potential-hangs")
        let summary = toc.instrument("Hangs")?.detail(named: "Summary: Hangs")
        #expect(summary?.focusDestinations.first?.name == "Hangs")
    }

    @Test func processTracks() throws {
        let tracks = TraceListParsers.tracks(try Fixtures.text("list-tracks-process.txt")).map(ProcessTrack.init)
        #expect(tracks.count == 1)
        #expect(tracks[0].name == "HitchyCart")
        #expect(tracks[0].pid != nil)
    }

    @Test func hangsList() throws {
        let hangs = IntervalListParser.hangs(try Fixtures.text("hangs-list.md"))
        #expect(hangs.count == 3)
        #expect(hangs[0].durationMs == 711.51)
        #expect(hangs[0].hangType == "Hang")
        #expect(hangs[2].hangType == "Microhang")
        #expect(hangs[0].startNs == 5_899_466_000)
    }

    @Test func binaryImages() throws {
        let images = TraceListParsers.binaryImages(try Fixtures.text("binary-images.xml"))
        let app = try #require(images.first { $0.name == "HitchyCart" })
        #expect(app.path.hasSuffix("HitchyCart.app/HitchyCart"))
        #expect(images.contains { $0.name == "UIKitCore" && $0.path.hasPrefix("/System/") })
    }

    @Test func fixedWidthSummary() throws {
        let summary = try #require(FixedWidthSummary.parse(try Fixtures.text("syscalls-summary-main-hang2.txt")))
        let all = try #require(summary.rows.first)
        #expect(all.name == "* All *")
        #expect(all.depth == 0)
        let wait = try #require(summary.rows.first { $0.name == "semaphore_wait_trap" && $0.depth == 1 })
        #expect(wait.durationMs("Duration") == 682.31)
        #expect(wait.count("Count") == 1)
        let madvise = summary.rows.first { $0.name.hasPrefix("madvise(") }
        #expect(madvise?.depth == 2)
    }
}

@Suite("Call tree parser")
struct CallTreeParserTests {
    @Test func processCallTree() throws {
        let roots = try #require(CallTreeMarkdownParser.parse(try Fixtures.text("calltree-process.md")))
        #expect(roots.count == 1)
        let process = roots[0]
        #expect(process.symbolName.hasPrefix("HitchyCart ("))
        let main = try #require(process.mainThreadNode)
        #expect(main.totalTimeMs > 1000)
        // Children totals never exceed the parent's.
        process.walk { node, _ in
            let childSum = node.children.reduce(0) { $0 + $1.totalTimeMs }
            // Values above 1 s print with 10 ms precision, so allow rounding slack.
            #expect(childSum <= node.totalTimeMs * 1.01 + 0.5)
        }
        var foundMapper = false
        process.walk { node, ancestors in
            if node.symbolName == "specialized static FeedMapper.parseCartResponse(_:)" {
                foundMapper = true
                #expect(node.moduleName == "HitchyCart")
                #expect(node.sourceLocation?.fileName == "HitchyCartApp.swift")
                #expect(node.threadName?.hasPrefix("Main Thread") == true)
                #expect(ancestors.count > 3)
            }
        }
        #expect(foundMapper)
    }

    @Test func symbolParsing() {
        let parsed = CallTreeMarkdownParser.parseSymbol(
            "static HitchyCartApp.$main() [inlined] (/Users/x/HitchyCartApp.swift:0) [disassembly]")
        #expect(parsed.name == "static HitchyCartApp.$main()")
        #expect(parsed.isInlined)
        #expect(parsed.sourceLocation == SourceLocation(path: "/Users/x/HitchyCartApp.swift", line: 0))

        let plain = CallTreeMarkdownParser.parseSymbol("CartViewModel.handlePayload(_:)")
        #expect(plain.name == "CartViewModel.handlePayload(_:)")
        #expect(plain.sourceLocation == nil)
    }

    @Test func syscallCallTreeUsesDurationColumns() throws {
        let roots = try #require(CallTreeMarkdownParser.parse(try Fixtures.text("syscalls-main-hang2.md")))
        var found: CallTreeNode?
        roots[0].walk { node, _ in if node.symbolName == "semaphore_wait_trap" { found = node } }
        let wait = try #require(found)
        #expect(wait.totalTimeMs > 600)
        #expect(wait.moduleName == "libsystem_kernel.dylib")
    }
}

@Suite("Triage parser")
struct TriageParserTests {
    @Test func parsesAllHangs() throws {
        let report = TriageMarkdownParser.parse(try Fixtures.text("triage-hangs.md"))
        #expect(report.traceDurationSeconds == 25.92)
        #expect(report.hangs.count == 3)

        let busy = report.hangs[0]
        #expect(busy.durationMs == 711.51)
        #expect(busy.hangType == "Hang")
        #expect(busy.mainThreadAvgCPUPercent == 97.8)
        #expect(busy.profile != nil)

        let blocked = report.hangs[1]
        #expect(blocked.mainThreadAvgCPUPercent == 0.4)
        #expect(blocked.profile == nil)
        #expect(blocked.systemCalls.first?.name == "semaphore_wait_trap")
        #expect(blocked.systemCalls.first?.totalMs == 682.31)

        #expect(report.hangs[2].hangType == "Microhang")
    }
}

@Suite("Symbol normalization")
struct SymbolNormalizerTests {
    @Test func keys() {
        #expect(SymbolNormalizer.key(for: "specialized static FeedMapper.parseCartResponse(_:)") == "static FeedMapper.parseCartResponse(_:)")
        #expect(SymbolNormalizer.key(for: "closure #3 in closure #1 in Foo.bar()") == "closure in closure in Foo.bar()")
    }

    @Test func searchTerms() {
        #expect(SymbolNormalizer.searchTerms(for: "specialized static FeedMapper.parseCartResponse(_:)") == ["FeedMapper", "parseCartResponse"])
        #expect(SymbolNormalizer.searchTerms(for: "closure #1 in closure #1 in HitchyCartApp.body.getter") == ["HitchyCartApp", "body"])
        #expect(SymbolNormalizer.searchTerms(for: "-[CartCell layoutSubviews]") == ["CartCell", "layoutSubviews"])
        #expect(SymbolNormalizer.searchTerms(for: "CartViewModel.handlePayload(_:)") == ["CartViewModel", "handlePayload"])
        #expect(SymbolNormalizer.searchTerms(for: "sqlite3_step") == ["sqlite3_step"])
        #expect(SymbolNormalizer.searchTerms(for: "0x1c09f1f2b").isEmpty)
        #expect(SymbolNormalizer.searchTerms(for: "protocol witness for Decodable.init(from:) in conformance CartResponse") == ["Decodable", "CartResponse"])
    }

    @Test func addressLabels() {
        #expect(SymbolNormalizer.isAddress("0x1000b182d (HitchyCart +0x982d) <29DA8A62>"))
        #expect(SymbolNormalizer.binaryName(inAddressLabel: "0x1000b182d (HitchyCart +0x982d) <29DA8A62>") == "HitchyCart")
        #expect(!SymbolNormalizer.isAddress("main"))
    }
}
