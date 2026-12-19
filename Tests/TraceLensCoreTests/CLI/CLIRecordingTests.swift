import Foundation
import Testing
import TraceLensCLI
@testable import TraceLensCore

/// `tracelens record`, `stop` and `status`, with the discovery fixtures, a fake xctrace and the fixture extractor.
@Suite("tracelens record, stop and status")
struct CLIRecordingTests {
    static let simTarget = "sim-hitchycart-tracelensdiscoverytmp"
    static let deviceTarget = "dev-alexsiphone-hitchycart"

    @Test func recordThenStopStoresAResultWithFlowTargetPresetAndConfiguration() async throws {
        let cli = try CLIHarness()
        try cli.prepareRecording()

        let record = await cli.run("record", "--target", Self.simTarget, "--flow", "checkout", "--preset", "cpu-hangs")
        #expect(record.exitCode == 0, "\(record.stderr)")
        #expect(record.stdout.contains("checkout"))
        #expect(record.stdout.contains("`tracelens stop`"))

        let stop = await cli.run("stop", "--json")
        #expect(stop.exitCode == 0, "\(stop.stderr)")
        let json = try stop.json()
        let resultID = try #require(json["resultID"] as? String)
        let stored = try #require(try await SharedResultStore(paths: cli.paths).record(resultID))
        #expect(stored.flowLabel == "checkout")
        #expect(stored.buildID == Self.simTarget)
        #expect(stored.preset == .cpuAndHangs)
        #expect(stored.buildConfiguration == "Release")
        #expect(json["flowLabel"] as? String == "checkout")
    }

    @Test func attachSkipsInstallAndRecordsRunningPID() async throws {
        let cli = try CLIHarness()
        try cli.prepareRecording()

        let record = await cli.run("record", "--target", Self.simTarget, "--flow", "checkout", "--attach", "--json")
        #expect(record.exitCode == 0, "\(record.stderr)")
        let recordJSON = try record.json()
        #expect((recordJSON["recordingID"] as? String)?.hasPrefix("rec_") == true)
        #expect(!cli.runner.calls.contains { $0.contains("install") })
        #expect(cli.recorder.spawned.first?.suffix(2) == ["--attach", "96853"])

        let stop = await cli.run("stop", "--json")
        #expect(stop.exitCode == 0, "\(stop.stderr)")
        let resultID = try #require(try stop.json()["resultID"] as? String)
        let stored = try #require(try await SharedResultStore(paths: cli.paths).record(resultID))
        #expect(stored.binaryID == nil)
    }

    @Test func attachFailsWhenAppIsNotRunning() async throws {
        let cli = try CLIHarness()
        try cli.prepareRecording()

        let record = await cli.run("record", "--target", Self.deviceTarget, "--flow", "checkout", "--attach", "--allow-device")

        #expect(record.exitCode == 9)
        #expect(record.stderr.contains("Drop --attach"))
        #expect(cli.recorder.spawned.isEmpty)
    }
}

@Suite("tracelens stop after the Recording stopped elsewhere")
struct CLIStopElsewhereTests {
    /// What the app does when its Stop button is pressed, or when it sees xctrace finish at the time limit.
    static func stopInApp(_ cli: CLIHarness) async throws -> String? {
        let service = RecordingService(paths: cli.paths, runner: cli.runner, processes: cli.recorder)
        let stopped = try await service.stop()
        let orchestrator = TraceAnalysisOrchestrator(extractor: cli.extractor, store: try SharedResultStore(paths: cli.paths))
        return try await service.analyzeStopped(stopped, with: orchestrator).record?.resultID
    }

    @Test func stoppingInTheAppThenStopReturnsThatResult() async throws {
        let cli = try CLIHarness()
        try cli.prepareRecording()
        #expect(await cli.run("record", "--target", CLIRecordingTests.simTarget, "--flow", "checkout").exitCode == 0)

        let appResultID = try #require(try await Self.stopInApp(cli))
        let stop = await cli.run("stop", "--json")

        #expect(stop.exitCode == 0, "\(stop.stderr)")
        #expect(try stop.json()["resultID"] as? String == appResultID)
        #expect(try await SharedResultStore(paths: cli.paths).list().count == 1)
    }

    @Test func stopWaitsForTheAppsAnalysisInProgress() async throws {
        let cli = try CLIHarness()
        try cli.prepareRecording()
        #expect(await cli.run("record", "--target", CLIRecordingTests.simTarget, "--flow", "checkout").exitCode == 0)
        // The app has claimed the Recording but its analysis hasn't finished.
        let service = RecordingService(paths: cli.paths, runner: cli.runner, processes: cli.recorder)
        let stopped = try await service.stop()
        let analysis = Task {
            try await Task.sleep(for: .milliseconds(600))
            let orchestrator = TraceAnalysisOrchestrator(extractor: cli.extractor, store: try SharedResultStore(paths: cli.paths))
            return try await service.analyzeStopped(stopped, with: orchestrator).record?.resultID
        }

        let stop = await cli.run("stop", "--json")

        let appResultID = try #require(try await analysis.value)
        #expect(stop.exitCode == 0, "\(stop.stderr)")
        #expect(try stop.json()["resultID"] as? String == appResultID)
    }

    @Test func timeLimitThenStopAnalyzesAndReturnsTheResult() async throws {
        let cli = try CLIHarness()
        try cli.prepareRecording()
        #expect(await cli.run("record", "--target", CLIRecordingTests.simTarget, "--flow", "checkout", "--time-limit", "30s").exitCode == 0)
        let pid = try #require(RecordingService(paths: cli.paths).active()?.pid)
        #expect(cli.recorder.spawned.first?.contains("30s") == true)

        cli.recorder.finish(pid)  // xctrace exits at its time limit while the app is closed
        let status = try await cli.run("status", "--json").json()
        let stop = await cli.run("stop", "--json")

        #expect(status["state"] as? String == "finished")
        #expect(stop.exitCode == 0, "\(stop.stderr)")
        #expect(cli.recorder.interrupted.isEmpty)
        let resultID = try #require(try stop.json()["resultID"] as? String)
        #expect(try await SharedResultStore(paths: cli.paths).record(resultID)?.flowLabel == "checkout")
    }

    @Test func stopHandsBackAResultOnlyOnce() async throws {
        let cli = try CLIHarness()
        try cli.prepareRecording()
        #expect(await cli.run("record", "--target", CLIRecordingTests.simTarget, "--flow", "checkout").exitCode == 0)
        _ = try await Self.stopInApp(cli)
        #expect(await cli.run("stop").exitCode == 0)

        let again = await cli.run("stop")

        #expect(again.exitCode == 6)
        #expect(again.stderr == "error: No Recording is running. Start one with `tracelens record`.\n")
    }

    @Test func aRecordingStartedAndStoppedInTheAppIsNotHandedToStop() async throws {
        let cli = try CLIHarness()
        try cli.prepareRecording()
        let discovery = await BuildDiscoveryService(runner: cli.runner, derivedDataRoot: cli.derivedData).discover()
        let target = try #require(discovery.target(CLIRecordingTests.simTarget))
        let service = RecordingService(paths: cli.paths, runner: cli.runner, processes: cli.recorder)
        _ = try await service.start(RecordingRequest(target: target, label: "Browse", flowLabel: "Browse"))
        _ = try await Self.stopInApp(cli)

        #expect(await cli.run("stop").exitCode == 6)
    }

    @Test func concurrentStopSendsOnlyOneInterruptAndReturnsTheSameResult() async throws {
        let cli = try CLIHarness()
        try cli.prepareRecording()
        cli.recorder.finishOnInterrupt = false
        #expect(await cli.run("record", "--target", CLIRecordingTests.simTarget, "--flow", "checkout").exitCode == 0)
        let pid = try #require(RecordingService(paths: cli.paths).active()?.pid)

        // The app starts stopping and waits for xctrace to finalize.
        let appStop = Task { try await Self.stopInApp(cli) }
        while cli.recorder.interrupted.isEmpty { try await Task.sleep(for: .milliseconds(20)) }

        // While xctrace is still finalizing, `tracelens stop` arrives: it must not interrupt again.
        let cliStop = Task { await cli.run("stop", "--json") }
        try await Task.sleep(for: .milliseconds(100))
        #expect(cli.recorder.interrupted == [pid])

        cli.recorder.finish(pid)
        let appResultID = try #require(try await appStop.value)
        let stop = await cliStop.value
        #expect(stop.exitCode == 0, "\(stop.stderr)")
        #expect(try stop.json()["resultID"] as? String == appResultID)
        #expect(cli.recorder.interrupted == [pid])
    }

    @Test func failedNewRecordDoesNotLeakAnEarlierUncollectedResult() async throws {
        let cli = try CLIHarness()
        try cli.prepareRecording()
        #expect(await cli.run("record", "--target", CLIRecordingTests.simTarget, "--flow", "first").exitCode == 0)
        _ = try await Self.stopInApp(cli)

        cli.recorder.failStart = true
        let second = await cli.run("record", "--target", CLIRecordingTests.simTarget, "--flow", "second")
        #expect(second.exitCode == 9)

        let stop = await cli.run("stop")
        #expect(stop.exitCode == 6)
    }

    @Test func stopFailsPromptlyWhenClaimerProcessExitedBeforeSettling() async throws {
        let cli = try CLIHarness()
        try cli.prepareRecording()
        #expect(await cli.run("record", "--target", CLIRecordingTests.simTarget, "--flow", "checkout").exitCode == 0)
        let service = RecordingService(paths: cli.paths, runner: cli.runner, processes: cli.recorder)
        let recording = try await service.stop()
        // Simulate a claiming process that exited before writing a Result or failure.
        let dead = StoppedRecording(recording: recording, claimerPID: 999_999)
        let encoder = JSONEncoder()
        encoder.dateEncodingStrategy = .iso8601
        try encoder.encode(dead).write(to: cli.paths.lastRecording, options: .atomic)

        let stop = await cli.run("stop")

        #expect(stop.exitCode == 4)
        #expect(stop.stderr.contains("exited before storing a Result"))
    }
}

@Suite("tracelens record refusals, warnings and status")
struct CLIRecordGuardTests {
    static let sim = CLIRecordingTests.simTarget
    static let device = CLIRecordingTests.deviceTarget

    @Test func physicalDeviceIsRefusedWithoutAllowDevice() async throws {
        let cli = try CLIHarness()
        try cli.prepareRecording()

        let result = await cli.run("record", "--target", Self.device, "--flow", "checkout")

        #expect(result.exitCode == 8)
        #expect(result.stderr.contains("--allow-device"))
        #expect(cli.recorder.spawned.isEmpty)
        #expect(!cli.runner.calls.contains { $0.contains("install") })
    }

    @Test func physicalDeviceRecordsWithAllowDevice() async throws {
        let cli = try CLIHarness()
        try cli.prepareRecording()

        let result = await cli.run("record", "--target", Self.device, "--flow", "checkout", "--allow-device")

        #expect(result.exitCode == 0, "\(result.stderr)")
        #expect(cli.runner.calls.contains { $0.starts(with: ["/usr/bin/xcrun", "devicectl", "device", "install", "app"]) })
        #expect(cli.recorder.spawned.count == 1)
    }

    @Test func debugBuildPrintsATimingWarningAndReleaseDoesNot() async throws {
        let debug = try CLIHarness()
        try debug.prepareRecording(simulatorConfiguration: "Debug")
        let release = try CLIHarness()
        try release.prepareRecording(simulatorConfiguration: "Release")

        let debugOut = await debug.run("record", "--target", Self.sim, "--flow", "checkout")
        let releaseOut = await release.run("record", "--target", Self.sim, "--flow", "checkout")
        let debugJSON = try await debug.run("status", "--json").json()

        #expect(debugOut.exitCode == 0 && releaseOut.exitCode == 0)
        #expect(debugOut.stdout.contains("Warning: HitchyCart is a Debug build"))
        #expect(!releaseOut.stdout.contains("Warning:"))
        #expect(debugJSON["state"] as? String == "recording")
    }

    @Test func debugWarningAppearsInJSON() async throws {
        let cli = try CLIHarness()
        try cli.prepareRecording(simulatorConfiguration: "Debug")

        let json = try await cli.run("record", "--target", Self.sim, "--flow", "checkout", "--json").json()

        #expect((json["warnings"] as? [String])?.first?.contains("Debug build") == true)
        #expect(json["timeLimitSeconds"] as? Int == 60)
        #expect(json["startedFrom"] as? String == "cli")
    }

    @Test func secondRecordWhileOneIsRunningIsRefused() async throws {
        let cli = try CLIHarness()
        try cli.prepareRecording()
        #expect(await cli.run("record", "--target", Self.sim, "--flow", "checkout").exitCode == 0)

        let second = await cli.run("record", "--target", Self.sim, "--flow", "browse")

        #expect(second.exitCode == 5)
        #expect(second.stderr.contains("`tracelens stop`"))
        #expect(cli.recorder.spawned.count == 1)
    }

    @Test func offlineTargetIsRefused() async throws {
        let cli = try CLIHarness()
        try cli.prepareRecording(deviceConnected: false)

        let result = await cli.run("record", "--target", Self.device, "--flow", "checkout", "--allow-device")

        #expect(result.exitCode == 7)
        #expect(result.stderr.contains("offline"))
    }

    @Test func unknownTargetIsRefused() async throws {
        let cli = try CLIHarness()
        try cli.prepareRecording()

        let result = await cli.run("record", "--target", "sim-nope-iphone", "--flow", "checkout")

        #expect(result.exitCode == 7)
        #expect(result.stderr.contains("`tracelens targets`"))
    }

    @Test func stopWithNothingRunningIsRefused() async throws {
        let cli = try CLIHarness()

        let result = await cli.run("stop")

        #expect(result.exitCode == 6)
    }

    @Test func statusReportsIdleThenTheRunningRecording() async throws {
        let cli = try CLIHarness()
        try cli.prepareRecording()
        let idle = await cli.run("status")
        #expect(idle.exitCode == 0)
        #expect(idle.stdout == "Idle: no Recording is running.\n")

        #expect(await cli.run("record", "--target", Self.sim, "--flow", "checkout").exitCode == 0)
        cli.clock.advance(by: 42)
        let running = await cli.run("status")
        let json = try await cli.run("status", "--json").json()

        #expect(running.stdout.contains("Flow `checkout` on Target `\(Self.sim)`"))
        #expect(running.stdout.contains("00:42 elapsed of a 60 s time limit"))
        let recording = try #require(json["recording"] as? [String: Any])
        #expect(json["state"] as? String == "recording")
        #expect(recording["flowLabel"] as? String == "checkout")
        #expect(recording["buildID"] as? String == Self.sim)
        #expect(recording["elapsedSeconds"] as? Int == 42)
    }

    @Test func timeLimitOptionParsing() async throws {
        let cli = try CLIHarness()
        try cli.prepareRecording()

        let bad = await cli.run("record", "--target", Self.sim, "--flow", "checkout", "--time-limit", "soon")
        let none = try await cli.run("record", "--target", Self.sim, "--flow", "checkout", "--time-limit", "none", "--json").json()

        #expect(bad.exitCode == 2)
        #expect(none["timeLimitSeconds"] == nil)
        #expect(cli.recorder.spawned.first?.contains("--time-limit") == false)
    }

    @Test func helpDocumentsTheRecordingExitCodes() async throws {
        let cli = try CLIHarness()

        let help = await cli.run("--help").stdout

        for line in ["5  a Recording is already running", "6  no Recording is running", "7  Target not found or offline",
                     "8  physical device refused without --allow-device"] {
            #expect(help.contains(line), "\(line)")
        }
    }
}
