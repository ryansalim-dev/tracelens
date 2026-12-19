import Foundation
import Testing
@testable import TraceLensCore

enum DiscoveryFixtures {
    static let directory = Bundle.module.resourceURL!.appendingPathComponent("Fixtures/xcode27.2-discovery")
    static func data(_ name: String) throws -> Data { try Data(contentsOf: directory.appendingPathComponent(name)) }
    static func text(_ name: String) throws -> String { String(decoding: try data(name), as: UTF8.self) }
}

@Suite("Discovery parsing")
struct DiscoveryParsingTests {
    @Test func devicectlKeepsOnlyPhysicalDevices() throws {
        let devices = try DiscoveryParsers.physicalDevices(devicectlJSON: DiscoveryFixtures.data("devicectl-list-devices.json"))
        #expect(devices.count == 1)
        let phone = try #require(devices.first)
        #expect(phone.name == "Alex’s iPhone")
        #expect(phone.kind == .device)
        #expect(phone.osVersion == "iOS 27.2.1")
        #expect(phone.state == .offline)
        #expect(phone.developerModeEnabled == true)
        #expect(phone.model == "iPhone 15 Pro")
        #expect(!phone.isReady)
    }

    @Test func xctraceDeviceListSkipsHostAndSimulators() throws {
        let devices = DiscoveryParsers.physicalDevices(xctraceList: try DiscoveryFixtures.text("xctrace-list-devices.txt"))
        #expect(devices.count == 1)
        #expect(devices.first?.name == "Alex’s iPhone")
        #expect(devices.first?.osVersion == "iOS 27.2.1")
        #expect(devices.first?.udid == "00008130-0000000000000001")
        #expect(devices.first?.state == .offline)
    }

    @Test func instrumentList() throws {
        let instruments = DiscoveryParsers.instruments(xctraceList: try DiscoveryFixtures.text("xctrace-list-instruments.txt"))
        for name in ["Hangs", "Hitches", "SwiftUI", "Swift Tasks", "Swift Actors", "System Call Trace", "Time Profiler"] {
            #expect(instruments.contains(name), "\(name)")
        }
        #expect(!instruments.contains { $0.hasPrefix("==") })
    }

    @Test func bootedSimulators() throws {
        let json = """
        {"devices":{"com.apple.CoreSimulator.SimRuntime.iOS-27-2":[
          {"udid":"AAA","name":"iPhone 17 Pro","state":"Booted","isAvailable":true},
          {"udid":"BBB","name":"iPhone 17e","state":"Shutdown","isAvailable":true}],
         "com.apple.CoreSimulator.SimRuntime.iOS-27-2-iPhone19-4":[]}}
        """
        let sims = try DiscoveryParsers.bootedSimulators(simctlJSON: Data(json.utf8))
        #expect(sims.map(\.udid) == ["AAA"])
        #expect(sims.first?.osVersion == "iOS 27.2")
        #expect(sims.first?.isSimulator == true)
    }

    @Test func bootedSimulatorFixture() throws {
        let sims = try DiscoveryParsers.bootedSimulators(simctlJSON: DiscoveryFixtures.data("simctl-list-devices-booted.json"))
        #expect(sims.count == 1)
        #expect(sims.first?.name == "TraceLens-Discovery-tmp")
        #expect(sims.first?.osVersion == "iOS 27.2")
    }

    @Test func runningAppsFixture() throws {
        let apps = DiscoveryParsers.runningSimulatorApps(launchctlList: try DiscoveryFixtures.text("simctl-launchctl-list.txt"))
        #expect(apps.contains(RunningApp(pid: 96853, bundleID: "dev.tracelens.samples.HitchyCart", name: "HitchyCart")))
        #expect(apps.allSatisfy { $0.pid > 0 })
    }

    @Test func runtimeVersions() {
        #expect(DiscoveryParsers.osVersion(fromRuntime: "com.apple.CoreSimulator.SimRuntime.iOS-27-2") == "iOS 27.2")
        #expect(DiscoveryParsers.osVersion(fromRuntime: "com.apple.CoreSimulator.SimRuntime.iOS-27-2-iPhone19-4") == "iOS 27.2")
    }

    @Test func runningSimulatorApps() {
        let text = "PID\tStatus\tLabel\n412\t0\tcom.apple.backboardd\n9071\t0\tUIKitApplication:dev.tracelens.samples.HitchyCart[6c2e][rb-legacy]\n-\t0\tUIKitApplication:com.apple.Preferences[1f00]\n"
        let apps = DiscoveryParsers.runningSimulatorApps(launchctlList: text)
        #expect(apps == [RunningApp(pid: 9071, bundleID: "dev.tracelens.samples.HitchyCart", name: "HitchyCart")])
    }
}

@Suite("Build discovery")
struct BuildDiscoveryTests {
    static let sim = RecordingDestination(udid: "SIM1", name: "iPhone 17 Pro", osVersion: "iOS 27.2", kind: .simulator, state: .booted)
    static let phone = RecordingDestination(udid: "DEV1", name: "Alex’s iPhone", osVersion: "iOS 27.2.1", kind: .device, state: .connected, developerModeEnabled: true)

    static func build(_ name: String, platform: DiscoveredBuild.Platform, config: String = "Debug", age: TimeInterval = 0, bundle: String? = nil) -> DiscoveredBuild {
        DiscoveredBuild(appPath: "/dd/\(config)-\(platform.rawValue)/\(name).app", bundleID: bundle ?? "com.example.\(name)",
                        displayName: name, executableName: name, platform: platform, configuration: config,
                        modifiedAt: Date(timeIntervalSince1970: 1_000_000 - age), dsymPath: nil)
    }

    @Test func slugsAndIDs() {
        #expect(BuildDiscoveryService.slug("Alex’s iPhone 17 Pro") == "alexsiphone17pro")
        #expect(BuildDiscoveryService.slug("Café") == "cafe")
        #expect(BuildDiscoveryService.buildID(destination: Self.sim, build: Self.build("HitchyCart", platform: .iphonesimulator)) == "sim-hitchycart-iphone17pro")
        #expect(BuildDiscoveryService.buildID(destination: Self.phone, build: Self.build("HitchyCart", platform: .iphoneos)) == "dev-alexsiphone-hitchycart")
    }

    @Test func pairsByPlatformAndKeepsNewestBuild() {
        let builds = [
            Self.build("Cart", platform: .iphonesimulator, config: "Release", age: 100),
            Self.build("Cart", platform: .iphonesimulator, config: "Debug", age: 0),
            Self.build("Cart", platform: .iphoneos, config: "Debug", age: 50),
            Self.build("Other", platform: .iphonesimulator, age: 10),
        ]
        let running = ["SIM1": [RunningApp(pid: 77, bundleID: "com.example.Cart", name: "Cart")]]
        let targets = BuildDiscoveryService.pair(destinations: [Self.sim, Self.phone], builds: builds, running: running)
        #expect(targets.map(\.buildID) == ["sim-cart-iphone17pro", "sim-other-iphone17pro", "dev-alexsiphone-cart"])
        #expect(targets[0].build.configuration == "Debug")
        #expect(targets[0].runningPID == 77)
        #expect(targets[1].runningPID == nil)
    }

    @Test func scansDerivedDataWithSiblingDSYM() throws {
        let root = FileManager.default.temporaryDirectory.appendingPathComponent("tl-dd-\(UUID().uuidString)")
        defer { try? FileManager.default.removeItem(at: root) }
        func makeApp(_ dir: String, _ name: String, bundle: String, dsym: Bool) throws {
            let products = root.appendingPathComponent("Proj-abc/Build/Products/\(dir)")
            let app = products.appendingPathComponent("\(name).app")
            try FileManager.default.createDirectory(at: app, withIntermediateDirectories: true)
            let plist: [String: Any] = ["CFBundleIdentifier": bundle, "CFBundleExecutable": name, "CFBundleName": name]
            try PropertyListSerialization.data(fromPropertyList: plist, format: .binary, options: 0)
                .write(to: app.appendingPathComponent("Info.plist"))
            try Data([0]).write(to: app.appendingPathComponent(name))
            if dsym { try FileManager.default.createDirectory(at: products.appendingPathComponent("\(name).app.dSYM"), withIntermediateDirectories: true) }
        }
        try makeApp("Release-iphonesimulator", "Cart", bundle: "com.example.cart", dsym: true)
        try makeApp("Debug-iphoneos", "Cart", bundle: "com.example.cart", dsym: false)
        try makeApp("Debug-iphonesimulator", "CartUITests-Runner", bundle: "com.example.xctrunner", dsym: false)
        try makeApp("Debug-maccatalyst", "Mac", bundle: "com.example.mac", dsym: false)

        let builds = BuildDiscoveryService(derivedDataRoot: root).scanBuilds()
        #expect(builds.count == 2)
        let sim = try #require(builds.first { $0.platform == .iphonesimulator })
        #expect(sim.configuration == "Release")
        #expect(sim.bundleID == "com.example.cart")
        #expect(sim.dsymPath?.hasSuffix("Cart.app.dSYM") == true)
        #expect(builds.first { $0.platform == .iphoneos }?.dsymPath == nil)
    }
}

@Suite("Recording")
struct RecordingTests {
    static func target(simulator: Bool = true) -> RecordTarget {
        let destination = simulator ? BuildDiscoveryTests.sim : BuildDiscoveryTests.phone
        let build = BuildDiscoveryTests.build("HitchyCart", platform: simulator ? .iphonesimulator : .iphoneos)
        return RecordTarget(buildID: BuildDiscoveryService.buildID(destination: destination, build: build), destination: destination, build: build)
    }

    @Test func simulatorPlanDropsHitchesAndSwiftUI() {
        let plan = RecordingPlan.make(preset: .allPillars, simulator: true, available: nil)
        #expect(plan.template == "Time Profiler")
        #expect(plan.instruments == ["Hangs", "System Call Trace", "Swift Tasks", "Swift Actors"])
        #expect(plan.notes.count == 2)
    }

    @Test func devicePlanKeepsEverythingAvailable() throws {
        let available = DiscoveryParsers.instruments(xctraceList: try DiscoveryFixtures.text("xctrace-list-instruments.txt"))
        let plan = RecordingPlan.make(preset: .allPillars, simulator: false, available: available)
        #expect(plan.instruments == ["Hangs", "Hitches", "System Call Trace", "SwiftUI", "Swift Tasks", "Swift Actors"])
        #expect(plan.notes.isEmpty)
        let missing = RecordingPlan.make(preset: .cpuAndHangs, simulator: false, available: ["Hangs"])
        #expect(missing.instruments == ["Hangs"])
        #expect(missing.notes.first?.contains("Hitches") == true)
    }

    @Test func recordArguments() {
        let request = RecordingRequest(target: Self.target(), label: "Checkout Flow", preset: .cpuAndHangs,
                                       timeLimitSeconds: 30, environment: ["HITCHY_ONLY": "json"])
        let plan = RecordingPlan.make(preset: .cpuAndHangs, simulator: true, available: nil)
        let args = RecordingService.arguments(request: request, plan: plan, output: URL(fileURLWithPath: "/t/x.trace"), notification: "n.1")
        #expect(args == ["record", "--device", "SIM1", "--template", "Time Profiler",
                         "--instrument", "Hangs", "--instrument", "System Call Trace",
                         "--run-name", "Checkout Flow", "--output", "/t/x.trace",
                         "--notify-tracing-started", "n.1", "--no-prompt", "--time-limit", "30s",
                         "--env", "HITCHY_ONLY=json", "--launch", "--", "/dd/Debug-iphonesimulator/HitchyCart.app"])
        var attach = request
        attach.mode = .attach(pid: 4242)
        attach.timeLimitSeconds = nil
        #expect(RecordingService.arguments(request: attach, plan: plan, output: URL(fileURLWithPath: "/t/x.trace"), notification: "n.1").suffix(2) == ["--attach", "4242"])
    }

    @Test func activeRecordingRoundTripAndStaleStatus() async throws {
        let home = FileManager.default.temporaryDirectory.appendingPathComponent("tl-rec-\(UUID().uuidString)")
        defer { try? FileManager.default.removeItem(at: home) }
        let paths = StorePaths(root: home)
        try paths.createDirectories()
        let service = RecordingService(paths: paths)
        #expect(service.status() == .idle)
        let recording = ActiveRecording(
            sessionID: "rec_1", pid: 999_999, tracePath: home.appendingPathComponent("traces/rec_1.trace").path,
            logPath: "/dev/null", label: "Flow", buildID: "sim-cart-iphone17pro", destinationUDID: "SIM1",
            destinationName: "iPhone 17 Pro", isSimulator: true, appPath: "/a.app", bundleID: "com.example.cart",
            dsymPath: "/a.app.dSYM", preset: .allPillars, instruments: ["Hangs"], notes: [],
            startedAt: Date(timeIntervalSince1970: 1_800_000_000), timeLimitSeconds: nil)
        try service.writeActive(recording)
        #expect(service.active() == recording)
        // pid 999999 is not a running xctrace, so the session counts as finished.
        #expect(service.status() == .finished(recording))
        #expect(recording.analysisRequest.dsym?.path == "/a.app.dSYM")
        #expect(recording.analysisRequest.source == .recorded(buildID: "sim-cart-iphone17pro"))
        // Stopping a finished session clears it and reports the missing trace.
        await #expect(throws: RecordingError.self) { try await service.stop() }
        #expect(service.status() == .idle)
    }

    @Test func refusesOfflineDevice() async throws {
        let home = FileManager.default.temporaryDirectory.appendingPathComponent("tl-rec-\(UUID().uuidString)")
        defer { try? FileManager.default.removeItem(at: home) }
        var target = Self.target(simulator: false)
        target.destination.state = .offline
        let service = RecordingService(paths: StorePaths(root: home))
        await #expect(throws: RecordingError.self) {
            try await service.start(RecordingRequest(target: target, label: "x"))
        }
    }

    @Test func ownProcessLiveness() throws {
        #expect(!RecordingService.isRecorderAlive(0))
        #expect(!RecordingService.isRecorderAlive(999_999))
        // A live process that is not xctrace must not count as a recorder.
        #expect(!RecordingService.isRecorderAlive(getpid()))
    }
}

/// Opt-in: `TRACELENS_RECORD_SMOKE=1 swift test --filter RecordingSmoke`. Creates its own
/// temporary simulator, records the HitchyCart sample (built by scripts/record-fixtures.sh)
/// through the real RecordingService, stops it with SIGINT and analyzes the result.
@Suite("Recording smoke", .enabled(if: ProcessInfo.processInfo.environment["TRACELENS_RECORD_SMOKE"] == "1"))
struct RecordingSmokeTests {
    @Test(.timeLimit(.minutes(20))) func recordsAndAnalyzesOnTemporarySimulator() async throws {
        let repo = URL(fileURLWithPath: #filePath).deletingLastPathComponent().deletingLastPathComponent().deletingLastPathComponent()
        let samples = repo.appendingPathComponent(".build-samples")
        try #require(FileManager.default.fileExists(atPath: samples.appendingPathComponent("Build/Products").path), "Run scripts/record-fixtures.sh once to build HitchyCart")
        let work = FileManager.default.temporaryDirectory.appendingPathComponent("tl-smoke-\(UUID().uuidString)")
        let derived = work.appendingPathComponent("DerivedData")
        try FileManager.default.createDirectory(at: derived, withIntermediateDirectories: true)
        try FileManager.default.createSymbolicLink(at: derived.appendingPathComponent("HitchyCart-smoke"), withDestinationURL: samples)
        defer { if ProcessInfo.processInfo.environment["TRACELENS_SMOKE_KEEP"] == nil { try? FileManager.default.removeItem(at: work) } }

        let runner = ProcessSubprocessRunner()
        let runtimes = try JSONSerialization.jsonObject(with: try await runner.xcrun(["simctl", "list", "runtimes", "-j"]).stdout) as! [String: Any]
        let runtime = try #require((runtimes["runtimes"] as! [[String: Any]]).last { r in
            (r["platform"] as? String) == "iOS" && ((r["supportedDeviceTypes"] as? [[String: Any]]) ?? []).contains { ($0["identifier"] as? String)?.hasSuffix("iPhone-17-Pro") == true }
        }?["identifier"] as? String)
        let udid = try await runner.xcrun(["simctl", "create", "TraceLens-RecordSmoke-tmp", "com.apple.CoreSimulator.SimDeviceType.iPhone-17-Pro", runtime])
            .stdoutString.trimmingCharacters(in: .whitespacesAndNewlines)
        func cleanup() async {
            _ = try? await runner.xcrun(["simctl", "shutdown", udid])
            _ = try? await runner.xcrun(["simctl", "delete", udid])
        }
        do {
            _ = try await runner.xcrun(["simctl", "boot", udid])
            _ = try await runner.xcrun(["simctl", "bootstatus", udid, "-b"], timeout: .seconds(900))

            let discovery = await BuildDiscoveryService(runner: runner, derivedDataRoot: derived, includePhysicalDevices: false).discover()
            let target = try #require(discovery.targets.first { $0.destination.udid == udid && $0.build.bundleID == "dev.tracelens.samples.HitchyCart" })
            #expect(target.buildID == "sim-hitchycart-tracelensrecordsmoketmp")

            let paths = StorePaths(root: work.appendingPathComponent("home"))
            try paths.createDirectories()
            let service = RecordingService(paths: paths, runner: runner)
            let request = RecordingRequest(target: target, label: "Smoke Flow", preset: .cpuAndHangs,
                                           environment: ["HITCHY_ONLY": "semaphore"])
            let started = try await service.start(request)
            #expect(FileManager.default.fileExists(atPath: paths.activeRecording.path))
            guard case .recording = service.status() else { Issue.record("not recording"); await cleanup(); return }
            try await Task.sleep(for: .seconds(20))
            let finished = try await service.stop()
            #expect(finished.sessionID == started.sessionID)
            #expect(!FileManager.default.fileExists(atPath: paths.activeRecording.path))
            #expect(service.status() == .idle)

            let store = try SharedResultStore(paths: paths)
            let (record, trace) = try await TraceAnalysisOrchestrator(store: store).analyzeAndStore(finished.analysisRequest)
            #expect(record?.label == "Smoke Flow")
            #expect(trace.capabilities.hasHangs)
            #expect(trace.findings.contains { $0.ruleID == "LOCK-MAIN-SEMAPHORE" },
                    "findings \(trace.findings.map(\.ruleID)), hangs \(trace.hangs.count), process \(trace.scope.processTitle ?? "-"), banners \(trace.banners.map(\.message)), trace \(finished.tracePath)")
        } catch {
            await cleanup()
            throw error
        }
        await cleanup()
    }
}
