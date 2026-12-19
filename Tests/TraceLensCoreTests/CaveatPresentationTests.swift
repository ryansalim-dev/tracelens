import Testing
@testable import TraceLensCore

@Suite("Caveat chips")
struct CaveatChipTests {
    @Test func simulatorRecordingBecomesASimulatorChip() {
        let message = "Recorded on a simulator: timings run on Mac hardware and Animation Hitches are unavailable. Confirm on a device before shipping."
        let chip = CaveatChip(banner: AnalysisBanner(kind: .info, message: message))
        #expect(chip.title == "Simulator")
        #expect(chip.icon == .simulator)
        #expect(chip.tone == .info)
        #expect(chip.message == message)
        #expect(chip.offersAttachDSYM == false)
    }

    @Test func unsymbolicatedAppFramesOfferAttachDSYM() {
        let message = "42% of app frames are unsymbolicated (HitchyCart). Attach a matching dSYM to see function names."
        let chip = CaveatChip(banner: AnalysisBanner(kind: .unsymbolicated, message: message))
        #expect(chip.title == "Unsymbolicated")
        #expect(chip.icon == .unsymbolicated)
        #expect(chip.tone == .warning)
        #expect(chip.message == message)
        #expect(chip.offersAttachDSYM)
    }

    @Test(arguments: [
        ("No Time Profiler track: hangs are listed but without call stacks or CPU hotspots.", "No Time Profiler"),
        ("No Hangs track: record with the Hangs instrument to detect hangs.", "No Hangs track"),
        ("Some future track is missing.", "Missing track"),
    ])
    func missingTrackNamesTheTrack(message: String, title: String) {
        let chip = CaveatChip(banner: AnalysisBanner(kind: .missingTrack, message: message))
        #expect(chip.title == title)
        #expect(chip.icon == .missingTrack)
        #expect(chip.tone == .warning)
        #expect(chip.message == message)
        #expect(!chip.offersAttachDSYM)
    }

    @Test func unsupportedTemplateBecomesAnUnsupportedTemplateChip() {
        let message = "This trace has no Time Profiler or Hangs data, which TraceLens v1 analyzes. The raw table of contents is shown instead."
        let chip = CaveatChip(banner: AnalysisBanner(kind: .unsupportedTemplate, message: message))
        #expect(chip.title == "Unsupported template")
        #expect(chip.icon == .unsupportedTemplate)
        #expect(chip.tone == .severe)
        #expect(chip.message == message)
        #expect(!chip.offersAttachDSYM)
    }

    @Test(arguments: [
        ("Not analyzed yet: SwiftUI, Allocations.", "Not analyzed yet", CaveatChip.Icon.notAnalyzed),
        ("Most system frames are unsymbolicated (62% of samples). On the simulator this happens when the SwiftUI instrument is recorded with Time Profiler, and can also happen on a newly created simulator. Findings rely on app frames only.",
         "System symbols missing", CaveatChip.Icon.unsymbolicated),
        ("Something else worth knowing.", "Note", CaveatChip.Icon.info),
    ])
    func otherInfoCaveatsGetTheirOwnTitle(message: String, title: String, icon: CaveatChip.Icon) {
        let chip = CaveatChip(banner: AnalysisBanner(kind: .info, message: message))
        #expect(chip.title == title)
        #expect(chip.icon == icon)
        #expect(chip.tone == .info)
        #expect(chip.message == message)
        // Only missing app symbols can be fixed by a dSYM; system frames can't.
        #expect(!chip.offersAttachDSYM)
    }

    @Test func chipsKeepTheBannerOrder() {
        let banners = [
            AnalysisBanner(kind: .unsymbolicated, message: "10% of app frames are unsymbolicated. Attach a matching dSYM to see function names."),
            AnalysisBanner(kind: .missingTrack, message: "No Hangs track: record with the Hangs instrument to detect hangs."),
            AnalysisBanner(kind: .info, message: "Recorded on a simulator: timings run on Mac hardware and Animation Hitches are unavailable. Confirm on a device before shipping."),
        ]
        #expect(CaveatChip.chips(for: banners).map(\.title) == ["Unsymbolicated", "No Hangs track", "Simulator"])
    }

    @Test func fixtureTraceHasOnlyTheSimulatorCaveat() async throws {
        let trace = try await Fixtures.analyzed()
        #expect(CaveatChip.chips(for: trace.banners).map(\.title) == ["Simulator"])
    }
}
