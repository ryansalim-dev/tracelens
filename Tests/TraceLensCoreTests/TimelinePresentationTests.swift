import Testing
@testable import TraceLensCore

@Suite("Findings overview: timeline strip")
struct TimelinePresentationTests {
    @Test func fixtureDrawsItsThreeHangsOnTheWholeTraceAxis() async throws {
        let trace = try await Fixtures.analyzed()
        let timeline = TimelinePresentation.timeline(for: trace)
        #expect(timeline.startSeconds == 0)
        #expect(abs(timeline.endSeconds - 25.915448) < 0.001)
        let events = timeline.events.sorted { $0.startSeconds < $1.startSeconds }
        #expect(events.map(\.kind) == [.hang, .hang, .hang])
        // hangs-list.md: 5.899 s / 711.51 ms, 8.387 s / 685.55 ms, 11.214 s / 337.58 ms
        #expect(events.map { Formatting.number($0.startSeconds, decimals: 3) } == ["5.899", "8.387", "11.214"])
        #expect(zip(events.map(\.durationSeconds), [0.71151, 0.68555, 0.33758]).allSatisfy { abs($0 - $1) < 0.00001 })
        #expect(events.map(\.typeName) == ["Hang", "Hang", "Microhang"])
    }
}

extension TimelinePresentationTests {
    @Test func hitchesAreDrawnAsHitchesBesideHangs() throws {
        let trace = timelineTrace(hangs: [hang("hang-1", atSeconds: 2, durationMs: 400, severity: .severe)],
                                  hitches: [hitch("hitch-1", atSeconds: 3.5, durationMs: 50, severity: .warning)])
        let events = TimelinePresentation.timeline(for: trace).events
        let hitch = try #require(events.first { $0.id == "hitch-1" })
        #expect(hitch.kind == .hitch)
        #expect(hitch.typeName == "Hitch")
        #expect(hitch.startSeconds == 3.5)
        #expect(hitch.durationSeconds == 0.05)
        #expect(hitch.severity == .warning)
        #expect(events.map(\.id) == ["hang-1", "hitch-1"])
    }
}

extension TimelinePresentationTests {
    /// A scoped Result's duration is the window length, but its hang starts stay measured from the whole-trace start.
    @Test func scopedResultSpansItsWindowAndPlacesHangsWithinIt() throws {
        let scope = TraceScope(runNumber: 1, processTitle: "App (1)", timeStartNs: 5_000_000_000, timeEndNs: 9_000_000_000)
        let trace = timelineTrace(scope: scope, durationSeconds: 4,
                                  hangs: [hang("hang-1", atSeconds: 6, durationMs: 1000)])
        let timeline = TimelinePresentation.timeline(for: trace)
        #expect(timeline.startSeconds == 5)
        #expect(timeline.endSeconds == 9)
        let span = timeline.span(of: try #require(timeline.events.first))
        #expect(span.start == 0.25)
        #expect(span.width == 0.25)
    }

    @Test func positionsMapBothWaysBetweenSecondsAndAxisFraction() {
        let scope = TraceScope(runNumber: 1, processTitle: nil, timeStartNs: 2_000_000_000, timeEndNs: 6_000_000_000)
        let timeline = TimelinePresentation.timeline(for: timelineTrace(scope: scope, durationSeconds: 4))
        #expect(timeline.fraction(atSeconds: 3) == 0.25)
        #expect(timeline.seconds(atFraction: 0.75) == 5)
        // Outside the axis clamps to its ends.
        #expect(timeline.fraction(atSeconds: 1) == 0)
        #expect(timeline.fraction(atSeconds: 7) == 1)
        #expect(timeline.seconds(atFraction: 1.5) == 6)
    }

    @Test func incidentsStraddlingTheWindowAreClippedToTheAxis() throws {
        let scope = TraceScope(runNumber: 1, processTitle: nil, timeStartNs: 5_000_000_000, timeEndNs: 9_000_000_000)
        let trace = timelineTrace(scope: scope, durationSeconds: 4,
                                  hangs: [hang("hang-1", atSeconds: 4, durationMs: 2000),
                                          hang("hang-2", atSeconds: 8, durationMs: 2000)])
        let timeline = TimelinePresentation.timeline(for: trace)
        let early = timeline.span(of: try #require(timeline.events.first { $0.id == "hang-1" }))
        #expect(early.start == 0)
        #expect(early.width == 0.25)
        let late = timeline.span(of: try #require(timeline.events.first { $0.id == "hang-2" }))
        #expect(late.start == 0.75)
        #expect(late.width == 0.25)
    }

    @Test func emptyAxisPlacesEverythingAtTheStart() {
        let timeline = TimelinePresentation.timeline(for: timelineTrace(durationSeconds: 0))
        #expect(timeline.fraction(atSeconds: 3) == 0)
        #expect(timeline.seconds(atFraction: 0.5) == 0)
    }
}

extension TimelinePresentationTests {
    @Test func axisIsLabelledAtStartMidpointAndEnd() async throws {
        let timeline = TimelinePresentation.timeline(for: try await Fixtures.analyzed())
        #expect(timeline.axisLabels == ["0s", "13s", "25.9s"])
    }

    @Test func scopedAxisIsLabelledWithTheWindowsTimesFromTraceStart() {
        let scope = TraceScope(runNumber: 1, processTitle: nil, timeStartNs: 5_200_000_000, timeEndNs: 9_000_000_000)
        let timeline = TimelinePresentation.timeline(for: timelineTrace(scope: scope, durationSeconds: 3.8))
        #expect(timeline.axisLabels == ["5.2s", "7.1s", "9s"])
    }
}

extension TimelinePresentationTests {
    @Test func semaphoreFindingLinksTheBlockedHangAtEightSeconds() async throws {
        let trace = try await Fixtures.analyzed()
        let timeline = TimelinePresentation.timeline(for: trace)
        let semaphore = try #require(trace.findings.first { $0.ruleID == "LOCK-MAIN-SEMAPHORE" })
        let linked = TimelinePresentation.linkedEventIDs(for: semaphore, in: timeline)
        let starts = timeline.events.filter { linked.contains($0.id) }.map { Formatting.number($0.startSeconds, decimals: 3) }
        #expect(starts == ["8.387"])
    }

    @Test func linksToIncidentsOffTheTimelineAreIgnored() {
        let trace = timelineTrace(hangs: [hang("hang-1", atSeconds: 1, durationMs: 300),
                                          hang("hang-2", atSeconds: 4, durationMs: 300)],
                                  hitches: [hitch("hitch-1", atSeconds: 6, durationMs: 40)])
        let timeline = TimelinePresentation.timeline(for: trace)
        let linked = TimelinePresentation.linkedEventIDs(for: finding("F", linkedTo: ["hang-2", "hitch-1", "hang-9"]),
                                                         in: timeline)
        #expect(linked == ["hang-2", "hitch-1"])
    }

    @Test func selectedFindingHighlightsOnlyItsIncidents() {
        let trace = timelineTrace(hangs: [hang("hang-1", atSeconds: 1, durationMs: 300),
                                          hang("hang-2", atSeconds: 4, durationMs: 300)])
        let timeline = TimelinePresentation.timeline(for: trace)
        #expect(TimelinePresentation.highlightedEventIDs(for: finding("F", linkedTo: ["hang-2"]), in: timeline) == ["hang-2"])
        // A Finding with no incidents (e.g. a Time Profiler hotspot) dims every bar.
        #expect(TimelinePresentation.highlightedEventIDs(for: finding("G", linkedTo: []), in: timeline).isEmpty)
    }

    @Test func withNoFindingSelectedEveryIncidentIsHighlighted() {
        let trace = timelineTrace(hangs: [hang("hang-1", atSeconds: 1, durationMs: 300)],
                                  hitches: [hitch("hitch-1", atSeconds: 6, durationMs: 40)])
        let timeline = TimelinePresentation.timeline(for: trace)
        #expect(TimelinePresentation.highlightedEventIDs(for: nil, in: timeline) == ["hang-1", "hitch-1"])
    }
}

extension TimelinePresentationTests {
    @Test func hoverNamesTypeStartAndDuration() async throws {
        let timeline = TimelinePresentation.timeline(for: try await Fixtures.analyzed())
        let details = timeline.events.sorted { $0.startSeconds < $1.startSeconds }.map(\.hoverText)
        #expect(details == ["Hang at 5.899s · 712ms", "Hang at 8.387s · 686ms", "Microhang at 11.214s · 338ms"])
    }

    @Test func onlyHangsOpenInTheHangsView() {
        let trace = timelineTrace(hangs: [hang("hang-1", atSeconds: 1, durationMs: 300)],
                                  hitches: [hitch("hitch-1", atSeconds: 6, durationMs: 41.7)])
        let events = TimelinePresentation.timeline(for: trace).events
        #expect(events.map(\.hangToOpen) == ["hang-1", nil])
        #expect(events.last?.hoverText == "Hitch at 6.000s · 42ms")
    }
}

// MARK: - Synthetic traces

private func timelineTrace(
    scope: TraceScope = TraceScope(),
    durationSeconds: Double = 10,
    findings: [RankedFinding] = [],
    hangs: [HangIncident] = [],
    hitches: [HitchIncident] = []
) -> AnalyzedTrace {
    var capabilities = TraceCapabilities()
    capabilities.hasTimeProfiler = true
    capabilities.hasHangs = true
    return AnalyzedTrace(tracePath: "/tmp/synthetic.trace", label: "Synthetic", runs: [TraceRun(number: 1, name: "Run 1")],
                         processes: [ProcessTrack(title: "App (1)")], scope: scope, capabilities: capabilities,
                         metrics: TraceMetrics(durationSeconds: durationSeconds),
                         verdict: HealthVerdict(level: .healthy, reasons: []), findings: findings,
                         hangs: hangs, hitches: hitches, callTree: nil, hotspots: [], banners: [], rawTOC: "TOC",
                         binaryImages: [])
}

private func hang(_ id: String, atSeconds start: Double, durationMs: Double, severity: IncidentSeverity = .severe,
                  type: String = "Hang") -> HangIncident {
    HangIncident(id: id, startNs: UInt64(start * 1e9), durationMs: durationMs, hangType: type, severity: severity,
                 kind: .busy, mainThreadCPUPercent: 90, headline: "", triggerAppFrame: nil, heaviestStack: [],
                 blockingCalls: [], detectedCategories: [])
}

private func hitch(_ id: String, atSeconds start: Double, durationMs: Double,
                   severity: IncidentSeverity = .warning) -> HitchIncident {
    HitchIncident(id: id, startNs: UInt64(start * 1e9), durationMs: durationMs, severity: severity, headline: "",
                  triggerAppFrame: nil, heaviestStack: [], detectedCategories: [])
}

private func finding(_ id: String, linkedTo incidents: [String]) -> RankedFinding {
    RankedFinding(id: id, ruleID: "RULE-\(id)", pillar: .hangsAndHitches, severity: .severe, impactScore: 1,
                  title: "Finding \(id)", impactSummary: "", impactedTimeMs: 100, occurrenceCount: 1,
                  explanation: "", recommendation: "", triggerAppFrame: nil, representativeStacks: [],
                  sourceSearchTerms: [], linkedIncidentIDs: incidents)
}
