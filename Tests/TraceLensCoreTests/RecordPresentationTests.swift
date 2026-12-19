import Foundation
import Testing
@testable import TraceLensCore

@Suite("Record popover presentation")
struct RecordPresentationTests {
    static let sim = BuildDiscoveryTests.sim
    static let simBuild = BuildDiscoveryTests.build("HitchyCart", platform: .iphonesimulator)
    static let deviceBuild = BuildDiscoveryTests.build("HitchyCart", platform: .iphoneos)

    @Test func noDestinationsAsksToBootASimulatorFirst() {
        let hint = EmptyTargetsHint(discovery: DiscoveryResult())
        #expect(hint.title == "Nothing to record yet")
        #expect(hint.message == "Boot a simulator or connect a device with Developer Mode on, then refresh.")
        #expect(hint.steps.map(\.title) == ["Boot a simulator or connect a device", "Build your app in Xcode", "Match the build to the destination"])
        #expect(hint.steps.map(\.isDone) == [false, false, false])
    }

    @Test func destinationWithoutBuildsAsksToBuild() {
        let hint = EmptyTargetsHint(discovery: DiscoveryResult(destinations: [Self.sim]))
        #expect(hint.message == "Build your app in Xcode first. TraceLens looks for recent builds in DerivedData.")
        #expect(hint.steps.map(\.isDone) == [true, false, false])
    }

    @Test func mismatchedBuildsExplainThePlatformRule() {
        let hint = EmptyTargetsHint(discovery: DiscoveryResult(destinations: [Self.sim], builds: [Self.deviceBuild]))
        #expect(hint.message == "None of the recent builds match a booted simulator or a connected device (simulator builds need a simulator, device builds need a device).")
        #expect(hint.steps.map(\.isDone) == [true, true, false])
    }

    @Test func theNextStepIsTheFirstOneNotDone() {
        #expect(EmptyTargetsHint(discovery: DiscoveryResult()).nextStepIndex == 0)
        #expect(EmptyTargetsHint(discovery: DiscoveryResult(destinations: [Self.sim])).nextStepIndex == 1)
        #expect(EmptyTargetsHint(discovery: DiscoveryResult(destinations: [Self.sim], builds: [Self.deviceBuild])).nextStepIndex == 2)
    }

    @Test(arguments: [(0.0, "00:00"), (9.9, "00:09"), (75, "01:15"), (3_599, "59:59"), (-5, "00:00")])
    func elapsedTimeReadsAsMinutesAndSeconds(seconds: Double, text: String) {
        let start = Date(timeIntervalSince1970: 1_000)
        #expect(RecordingClock.elapsed(from: start, to: start.addingTimeInterval(seconds)) == text)
    }

    @Test func timeLimitsOfferManualStopThenFixedLengths() {
        #expect(TimeLimitOption.all.map(\.seconds) == [nil, 15, 30, 60, 120])
        #expect(TimeLimitOption.all.map(\.label) == ["None (stop manually)", "15 s", "30 s", "60 s", "120 s"])
    }

    static func target(destination: RecordingDestination = sim, build: DiscoveredBuild = simBuild, pid: Int32? = nil) -> RecordTarget {
        RecordTarget(buildID: BuildDiscoveryService.buildID(destination: destination, build: build), destination: destination, build: build, runningPID: pid)
    }

    @Test func targetPickerRowNamesAppAndDestinationAndRunningState() {
        #expect(TargetCard(target: Self.target(), preset: .cpuAndHangs).pickerLabel == "HitchyCart · iPhone 17 Pro")
        #expect(TargetCard(target: Self.target(pid: 77), preset: .cpuAndHangs).pickerLabel == "HitchyCart · iPhone 17 Pro (running)")
    }

    @Test func simulatorTargetDetailsListBuildAppDestinationAndDSYM() {
        let card = TargetCard(target: Self.target(), preset: .cpuAndHangs)
        #expect(card.rows.map(\.title) == ["Build id", "App", "Destination", "dSYM"])
        #expect(card.rows.map(\.value) == [
            "sim-hitchycart-iphone17pro",
            "com.example.HitchyCart · Debug",
            "iPhone 17 Pro (iOS 27.2) · Simulator",
            "none found next to the app",
        ])
        #expect(card.builtAt == Self.simBuild.modifiedAt)
        #expect(card.warning == nil)
    }

    @Test func linkedDSYMShowsItsBundleName() {
        var build = Self.simBuild
        build.dsymPath = "/dd/Debug-iphonesimulator/HitchyCart.app.dSYM"
        let card = TargetCard(target: Self.target(build: build), preset: .cpuAndHangs)
        #expect(card.rows.last?.value == "HitchyCart.app.dSYM (linked automatically)")
    }

    @Test func simulatorRecordingNotesExplainDroppedInstruments() {
        let card = TargetCard(target: Self.target(), preset: .allPillars)
        #expect(!card.notes.isEmpty)
        #expect(card.notes.contains { $0.localizedCaseInsensitiveContains("simulator") })
    }

    @Test func deviceTargetsWarnWhenNotReady() {
        let phone = BuildDiscoveryTests.phone
        var devModeOff = phone
        devModeOff.developerModeEnabled = false
        var offline = phone
        offline.state = .offline
        #expect(TargetCard(target: Self.target(destination: phone, build: Self.deviceBuild), preset: .cpuAndHangs).warning == nil)
        #expect(TargetCard(target: Self.target(destination: devModeOff, build: Self.deviceBuild), preset: .cpuAndHangs).warning
                == "Developer Mode is off on this device.")
        #expect(TargetCard(target: Self.target(destination: offline, build: Self.deviceBuild), preset: .cpuAndHangs).warning
                == "This device is offline. Connect and unlock it.")
        #expect(TargetCard(target: Self.target(destination: phone, build: Self.deviceBuild), preset: .cpuAndHangs).rows[2].value
                == "Alex’s iPhone (iOS 27.2.1)")
    }
}
