import Testing
import TraceLensCore

@Suite("Severity scale: one tone per severity and Verdict")
struct SeverityToneTests {
    @Test func incidentSeveritiesFollowTheScale() {
        #expect(IncidentSeverity.critical.tone == .critical)
        #expect(IncidentSeverity.severe.tone == .severe)
        #expect(IncidentSeverity.warning.tone == .warning)
        #expect(IncidentSeverity.info.tone == .info)
    }

    @Test func verdictsShareTheScale() {
        #expect(HealthLevel.critical.tone == .critical)
        #expect(HealthLevel.needsAttention.tone == .severe)
        #expect(HealthLevel.healthy.tone == .positive)
    }
}

@Suite("Debug --snapshot request from launch arguments")
struct SnapshotRequestTests {
    @Test func absentWithoutTheSnapshotFlagOrItsFolder() {
        #expect(SnapshotRequest(arguments: ["TraceLens", "--import", "/t.trace"]) == nil)
        #expect(SnapshotRequest(arguments: ["TraceLens", "--snapshot"]) == nil)
    }

    @Test func capturesEveryShotInLightAndDarkByDefault() throws {
        let request = try #require(SnapshotRequest(arguments: ["TraceLens", "--snapshot", "/tmp/shots"]))
        #expect(request.directory == "/tmp/shots")
        #expect(request.appearances == [.light, .dark])
        #expect(request.includes("findings"))
        #expect(request.includes("settings-modules"))
    }

    @Test func appearanceFlagNarrowsToOneAppearance() throws {
        let dark = try #require(SnapshotRequest(arguments: ["--snapshot", "/s", "--snapshot-appearance", "dark"]))
        #expect(dark.appearances == [.dark])
        let light = try #require(SnapshotRequest(arguments: ["--snapshot-appearance", "light", "--snapshot", "/s"]))
        #expect(light.appearances == [.light])
        let both = try #require(SnapshotRequest(arguments: ["--snapshot", "/s", "--snapshot-appearance", "both"]))
        #expect(both.appearances == [.light, .dark])
    }

    @Test func onlyFlagLimitsToNamedShotsAndGroups() throws {
        let request = try #require(SnapshotRequest(arguments: ["--snapshot", "/s", "--snapshot-only", "hangs,settings"]))
        #expect(request.includes("hangs"))
        #expect(request.includes("settings-modules"))
        #expect(request.includes("settings-cli"))
        #expect(!request.includes("findings"))
        #expect(request.includes("hangs-detail"))
        #expect(!request.includes("settingsx"))
    }

    @Test func eachShotIsNamedByShotAndAppearance() throws {
        let request = try #require(SnapshotRequest(arguments: ["--snapshot", "/s"]))
        #expect(request.fileName(for: "settings-modules", appearance: .dark) == "settings-modules-dark.png")
        #expect(request.fileName(for: "findings", appearance: .light) == "findings-light.png")
    }
}
