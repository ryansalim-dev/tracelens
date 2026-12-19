import Testing
@testable import TraceLensCore

@Suite("Findings overview: metric tiles")
struct MetricTilesTests {
    @Test func fixtureShowsThreeMetricTilesThenOneComingSoonTile() async throws {
        let trace = try await Fixtures.analyzed()
        let tiles = MetricTiles.tiles(for: trace)
        #expect(tiles.map(\.kind) == [.mainThread, .hangs, .findings, .comingSoon])
        // HitchyCart recorded Swift Concurrency, but nothing analyzes it yet: it still folds into "Coming soon".
        #expect(trace.capabilities.hasSwiftConcurrency)
        #expect(tiles.last?.comingSoonPillars == [.swiftUI, .swiftConcurrency])
    }

    @Test func hangsTileShowsCountWorstAndTotal() async throws {
        let trace = try await Fixtures.analyzed()
        let hangs = try #require(MetricTiles.tiles(for: trace).first { $0.kind == .hangs })
        #expect(hangs.title == "Hangs")
        #expect(hangs.value == "3")
        // hangs-list.md: 711.51 + 685.55 + 337.58 = 1734.64 ms
        #expect(hangs.detail == "worst 712ms · total 1.73s")
    }
}

extension MetricTilesTests {
    @Test func findingsTileCountsSevereOrWorse() throws {
        let trace = syntheticTrace(findings: [.critical, .severe, .warning, .info].enumerated().map { finding("F\($0)", $1) })
        let tile = try #require(MetricTiles.tiles(for: trace).first { $0.kind == .findings })
        #expect(tile.title == "Findings")
        #expect(tile.value == "4")
        #expect(tile.detail == "2 severe or worse")
    }
}

extension MetricTilesTests {
    @Test func mainThreadTileShowsCPUShareAndBusyTime() throws {
        let trace = syntheticTrace(metrics: TraceMetrics(durationSeconds: 10, mainThreadSampledMs: 1234, mainThreadCPUPercent: 42.4))
        let tile = try #require(MetricTiles.tiles(for: trace).first { $0.kind == .mainThread })
        #expect(tile.title == "Main Thread")
        #expect(tile.value == "42%")
        #expect(tile.detail == "1.23s busy")
        #expect(tile.isAvailable)
    }

    @Test func unrecordedTracksShowADashAndSaySo() throws {
        let trace = syntheticTrace(capabilities: TraceCapabilities())
        let tiles = MetricTiles.tiles(for: trace)
        let mainThread = try #require(tiles.first { $0.kind == .mainThread })
        let hangs = try #require(tiles.first { $0.kind == .hangs })
        for tile in [mainThread, hangs] {
            #expect(tile.value == "–")
            #expect(tile.detail == "not recorded")
            #expect(!tile.isAvailable)
        }
    }

    @Test func recordedHangsTrackWithoutHangsSaysNone() throws {
        let tile = try #require(MetricTiles.tiles(for: syntheticTrace()).first { $0.kind == .hangs })
        #expect(tile.value == "0")
        #expect(tile.detail == "none recorded")
        #expect(tile.isAvailable)
    }

    @Test func comingSoonTileNamesThePillarsStillToCome() throws {
        let tile = try #require(MetricTiles.tiles(for: syntheticTrace()).last)
        #expect(tile.kind == .comingSoon)
        #expect(tile.title == "More Pillars")
        #expect(tile.value == "SwiftUI & Swift Concurrency")
        #expect(tile.detail == "arrive in a later milestone")
    }
}

@Suite("Findings list and detail")
struct FindingsListTests {
    @Test func traceWithOnlyNotYetAnalyzedPillarsShowsTheRawTableOfContents() {
        var capabilities = TraceCapabilities()
        capabilities.hasSwiftConcurrency = true
        let content = FindingsPresentation.content(for: syntheticTrace(capabilities: capabilities))
        #expect(content == .rawTOC("TOC"))
    }

    @Test func analyzedTraceWithoutFindingsSaysSo() {
        #expect(FindingsPresentation.content(for: syntheticTrace()) == .noFindings)
    }

    @Test func fixtureListsEveryFindingRankedInOrder() async throws {
        let trace = try await Fixtures.analyzed()
        guard case .findings(let rows) = FindingsPresentation.content(for: trace) else {
            Issue.record("expected findings"); return
        }
        #expect(rows.map(\.id) == trace.findings.map(\.id))
        #expect(rows.map(\.rank) == Array(1...trace.findings.count))
        #expect(rows.map(\.ruleID).contains("LOCK-MAIN-SEMAPHORE"))
    }

    @Test func rowShowsImpactedTimeAndPillar() throws {
        let f = finding("A", .severe, impactedTimeMs: 682.4)
        guard case .findings(let rows) = FindingsPresentation.content(for: syntheticTrace(findings: [f])) else {
            Issue.record("expected findings"); return
        }
        #expect(rows.first?.subtitle == "682ms · Time Profiler")
    }
}

extension FindingsListTests {
    @Test func scopeToHangTargetsTheLongestLinkedHang() {
        let linked = finding("A", .severe, linkedTo: ["hang-1", "hang-3"])
        let trace = syntheticTrace(findings: [linked], hangs: [hang("hang-1", durationMs: 300),
                                                                hang("hang-2", durationMs: 900),
                                                                hang("hang-3", durationMs: 500)])
        #expect(FindingsPresentation.scopeHang(for: linked, in: trace)?.id == "hang-3")
    }

    @Test func findingWithoutALinkedHangOffersNoScope() {
        let unlinked = finding("A", .warning)
        let trace = syntheticTrace(findings: [unlinked], hangs: [hang("hang-1", durationMs: 300)])
        #expect(FindingsPresentation.scopeHang(for: unlinked, in: trace) == nil)
    }

    @Test func aResultOpensWithTheTopFindingSelected() async throws {
        let trace = try await Fixtures.analyzed()
        #expect(FindingsPresentation.initialSelection(for: trace) == trace.findings.first?.id)
        #expect(FindingsPresentation.initialSelection(for: syntheticTrace()) == nil)
    }
}

// MARK: - Synthetic traces

private func syntheticTrace(
    capabilities: TraceCapabilities = { var c = TraceCapabilities(); c.hasTimeProfiler = true; c.hasHangs = true; return c }(),
    metrics: TraceMetrics = TraceMetrics(durationSeconds: 10),
    findings: [RankedFinding] = [],
    hangs: [HangIncident] = []
) -> AnalyzedTrace {
    AnalyzedTrace(tracePath: "/tmp/synthetic.trace", label: "Synthetic", runs: [TraceRun(number: 1, name: "Run 1")],
                  processes: [ProcessTrack(title: "App (1)")], scope: TraceScope(), capabilities: capabilities,
                  metrics: metrics, verdict: HealthVerdict(level: .healthy, reasons: []), findings: findings,
                  hangs: hangs, hitches: [], callTree: nil, hotspots: [], banners: [], rawTOC: "TOC",
                  binaryImages: [])
}

private func finding(_ id: String, _ severity: IncidentSeverity, linkedTo incidents: [String] = [],
                     impactedTimeMs: Double = 100) -> RankedFinding {
    RankedFinding(id: id, ruleID: "RULE-\(id)", pillar: .timeProfiler, severity: severity, impactScore: 1,
                  title: "Finding \(id)", impactSummary: "", impactedTimeMs: impactedTimeMs, occurrenceCount: 1,
                  explanation: "", recommendation: "", triggerAppFrame: nil, representativeStacks: [],
                  sourceSearchTerms: [], linkedIncidentIDs: incidents)
}

private func hang(_ id: String, durationMs: Double) -> HangIncident {
    HangIncident(id: id, startNs: 1_000_000_000, durationMs: durationMs, hangType: "Hang", severity: .severe,
                 kind: .busy, mainThreadCPUPercent: 90, headline: "", triggerAppFrame: nil, heaviestStack: [],
                 blockingCalls: [], detectedCategories: [])
}

extension FindingsListTests {
    /// The "Scope to Hang" button's help names the linked Hang's start in the app's one seconds format.
    @Test func scopeToHangHelpNamesTheHangStart() {
        #expect(FindingsPresentation.scopeHangHelp(for: hang("hang-1", durationMs: 300))
                == "Re-analyze only the window around the linked Hang at 1.000s")
    }
}
