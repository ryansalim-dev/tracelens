import Foundation
import Testing
import TraceLensCLI
@testable import TraceLensCore

/// `tracelens targets`, driven by the Xcode 27.2 discovery fixtures (booted simulator
/// "TraceLens-Discovery-tmp" running HitchyCart, and "Alex’s iPhone") through the fake runner.
@Suite("tracelens targets")
struct CLITargetsTests {
    static let simTarget = "sim-hitchycart-tracelensdiscoverytmp"
    static let deviceTarget = "dev-alexsiphone-hitchycart"

    /// HitchyCart built for the simulator (Release, with dSYM) and for devices (Debug, no dSYM).
    static func makeHarness(deviceConnected: Bool = true) throws -> CLIHarness {
        let cli = try CLIHarness()
        try cli.respondWithDiscoveryFixtures(deviceConnected: deviceConnected)
        try cli.makeBuild("HitchyCart", bundleID: "dev.tracelens.samples.HitchyCart", configuration: "Release",
                          platform: "iphonesimulator", dsym: true)
        try cli.makeBuild("HitchyCart", bundleID: "dev.tracelens.samples.HitchyCart", configuration: "Debug",
                          platform: "iphoneos")
        return cli
    }

    static func row(_ id: String, in stdout: String) -> String? {
        stdout.split(separator: "\n").first { $0.hasPrefix("| \(id) |") }.map(String.init)
    }

    @Test func listsSimulatorAndDeviceTargetsWithConfigurationAndDSYM() async throws {
        let cli = try Self.makeHarness()

        let result = await cli.run("targets")

        #expect(result.exitCode == 0)
        #expect(result.stderr.isEmpty)
        let sim = try #require(Self.row(Self.simTarget, in: result.stdout))
        for text in ["HitchyCart", "TraceLens-Discovery-tmp", "iOS 27.2", "Simulator", "Release", "| yes |", "running (pid 96853)"] {
            #expect(sim.contains(text), "\(text) missing from \(sim)")
        }
        let device = try #require(Self.row(Self.deviceTarget, in: result.stdout))
        for text in ["Alex’s iPhone", "iOS 27.2.1", "Physical device", "Debug", "| no |", "connected"] {
            #expect(device.contains(text), "\(text) missing from \(device)")
        }
        #expect(result.stdout.contains("Next: confirm Target `\(Self.simTarget)` with the user, ask them to record it from the TraceLens app's Record bar, then run `tracelens show --latest`"))
    }

    @Test func physicalDevicesAreMarkedAsNeedingAllowDevice() async throws {
        let cli = try Self.makeHarness()

        let stdout = await cli.run("targets").stdout

        #expect(try #require(Self.row(Self.deviceTarget, in: stdout)).contains("`--allow-device`"))
        #expect(try #require(Self.row(Self.simTarget, in: stdout)).contains("--allow-device") == false)
        #expect(stdout.contains("Physical devices record only with `--allow-device`"))
    }

    @Test func offlineDeviceIsShownAsOffline() async throws {
        let cli = try Self.makeHarness(deviceConnected: false)

        let stdout = await cli.run("targets").stdout

        #expect(try #require(Self.row(Self.deviceTarget, in: stdout)).contains("offline"))
    }

    @Test func debugBuildsAreFlagged() async throws {
        let cli = try Self.makeHarness()

        let stdout = await cli.run("targets").stdout

        #expect(stdout.contains("Debug builds distort timings"))
    }

    @Test func jsonListsTargetsWithAllFields() async throws {
        let cli = try Self.makeHarness()

        let json = try await cli.run("targets", "--json").json()

        let targets = try #require(json["targets"] as? [[String: Any]])
        #expect(targets.map { $0["buildID"] as? String } == [Self.simTarget, Self.deviceTarget])
        let sim = targets[0]
        #expect(sim["bundleID"] as? String == "dev.tracelens.samples.HitchyCart")
        #expect(sim["appName"] as? String == "HitchyCart")
        #expect(sim["configuration"] as? String == "Release")
        #expect(sim["hasDSYM"] as? Bool == true)
        #expect((sim["dsymPath"] as? String)?.hasSuffix("HitchyCart.app.dSYM") == true)
        #expect(sim["isPhysicalDevice"] as? Bool == false)
        #expect(sim["requiresAllowDevice"] as? Bool == false)
        #expect(sim["runningPID"] as? Int == 96853)
        let destination = try #require(sim["destination"] as? [String: Any])
        #expect(destination["udid"] as? String == "3562C02C-2131-4D79-923E-7815220B2A23")
        #expect(destination["kind"] as? String == "simulator")
        #expect(destination["state"] as? String == "booted")
        let device = targets[1]
        #expect(device["configuration"] as? String == "Debug")
        #expect(device["hasDSYM"] as? Bool == false)
        #expect(device["isPhysicalDevice"] as? Bool == true)
        #expect(device["requiresAllowDevice"] as? Bool == true)
        #expect(device["isReady"] as? Bool == true)
        #expect((device["destination"] as? [String: Any])?["model"] as? String == "iPhone 15 Pro")
        #expect((json["warnings"] as? [String]) == [])
    }

    @Test func noDestinationsIsAHelpfulSuccess() async throws {
        let cli = try CLIHarness()
        cli.runner.respond(to: "simctl list devices booted", stdout: #"{"devices":{}}"#)
        try cli.makeBuild("HitchyCart", bundleID: "dev.tracelens.samples.HitchyCart")

        let result = await cli.run("targets")

        #expect(result.exitCode == 0)
        #expect(result.stdout.contains("No Targets found"))
        #expect(result.stdout.contains("Boot a simulator"))
        let json = try await cli.run("targets", "--json").json()
        #expect((json["targets"] as? [Any])?.isEmpty == true)
    }

    @Test func noBuildsIsAHelpfulSuccess() async throws {
        let cli = try CLIHarness()
        try cli.respondWithDiscoveryFixtures()

        let result = await cli.run("targets")

        #expect(result.exitCode == 0)
        #expect(result.stdout.contains("No Targets found"))
        #expect(result.stdout.contains("TraceLens-Discovery-tmp"))
        #expect(result.stdout.contains("Build and run your app in Xcode"))
    }

    @Test func toolFailuresAreReportedAsWarnings() async throws {
        let cli = try CLIHarness()
        cli.runner.respond(to: "simctl list devices booted", stdout: "", exitCode: 72)
        try cli.makeBuild("HitchyCart", bundleID: "dev.tracelens.samples.HitchyCart")

        let result = await cli.run("targets")

        #expect(result.exitCode == 0)
        #expect(result.stdout.contains("Warning: Could not list simulators"))
        let json = try await cli.run("targets", "--json").json()
        #expect((json["warnings"] as? [String])?.first?.hasPrefix("Could not list simulators") == true)
    }

    @Test func helpDescribesTheCommand() async throws {
        let cli = try CLIHarness()

        let result = await cli.run("targets", "--help")

        #expect(result.exitCode == 0)
        #expect(result.stdout.contains("USAGE: tracelens targets"))
        #expect(result.stdout.contains("--json"))
    }
}
