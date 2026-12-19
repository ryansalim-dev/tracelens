import ArgumentParser
import Foundation
import TraceLensCore

struct TargetsCommand: CLICommand {
    static let configuration = CommandConfiguration(
        commandName: "targets",
        abstract: "List the Targets you can record: booted simulators and connected devices paired with their Xcode builds.",
        discussion: """
            Builds come from Xcode's DerivedData (built in the last 30 days); for each app the newest build per \
            platform is paired. Physical devices record only with `tracelens record --allow-device`.
            """)

    @OptionGroup var output: OutputOptions

    func execute(_ context: CommandContext) async throws -> String {
        let service = BuildDiscoveryService(runner: context.dependencies.runner,
                                            derivedDataRoot: context.dependencies.derivedDataRoot)
        let discovery = await service.discover()
        if output.json {
            return try JSONOutput.encode(TargetsJSON(discovery))
        }
        return Self.markdown(discovery)
    }

    static func markdown(_ discovery: DiscoveryResult) -> String {
        var lines: [String] = discovery.warnings.map { "Warning: \(TraceLensCLI.oneLine($0))" }
        if !lines.isEmpty { lines.append("") }
        guard let first = discovery.targets.first else {
            lines.append("No Targets found.")
            lines.append("")
            if discovery.destinations.isEmpty {
                lines.append("No booted simulator or connected device. Boot a simulator (or connect a device), then run `tracelens targets` again.")
            } else {
                let names = discovery.destinations.map { "\($0.displayName)" }.joined(separator: ", ")
                lines.append("Found \(names), but no matching app build in Xcode's DerivedData.")
                lines.append("Build and run your app in Xcode for that destination, then run `tracelens targets` again.")
            }
            return lines.joined(separator: "\n")
        }
        lines += [
            "| Build id | App | Destination | Kind | Configuration | dSYM | Status |",
            "|---|---|---|---|---|---|---|",
        ]
        for target in discovery.targets {
            let destination = target.destination
            let kind = destination.isSimulator ? "Simulator" : "Physical device, needs `--allow-device`"
            let cells = [
                target.buildID,
                "\(target.build.displayName) (\(target.build.bundleID))",
                destination.displayName,
                kind,
                target.build.configuration,
                target.build.dsymPath == nil ? "no" : "yes",
                status(target),
            ]
            lines.append("| " + cells.map(Markdown.cell).joined(separator: " | ") + " |")
        }
        lines.append("")
        if discovery.targets.contains(where: { !$0.destination.isSimulator }) {
            lines.append("Physical devices record only with `--allow-device`, and only after the user agrees.")
        }
        if discovery.targets.contains(where: { $0.build.configuration == "Debug" }) {
            lines.append("Debug builds distort timings; prefer a Release build where you can.")
        }
        let suggested = discovery.targets.first { $0.destination.isSimulator && $0.destination.isReady } ?? first
        // Points at what works today; `tracelens record` will take over once it exists.
        lines.append("Next: confirm Target `\(suggested.buildID)` with the user, ask them to record it from the TraceLens app's Record bar, then run `tracelens show --latest`")
        return lines.joined(separator: "\n")
    }

    static func status(_ target: RecordTarget) -> String {
        let destination = target.destination
        var parts = [destination.state.rawValue]
        if destination.developerModeEnabled == false { parts.append("Developer Mode off") }
        if let pid = target.runningPID { parts.append("running (pid \(pid))") }
        return parts.joined(separator: ", ")
    }
}

/// `targets --json`. Field names are part of the CLI's contract.
struct TargetsJSON: Encodable {
    struct Destination: Encodable {
        var udid: String
        var name: String
        var osVersion: String
        var kind: String
        var state: String
        var model: String?
        var developerModeEnabled: Bool?

        init(_ destination: RecordingDestination) {
            udid = destination.udid
            name = destination.name
            osVersion = destination.osVersion
            kind = destination.kind.rawValue
            state = destination.state.rawValue
            model = destination.model
            developerModeEnabled = destination.developerModeEnabled
        }
    }

    struct Target: Encodable {
        var buildID: String
        var appName: String
        var bundleID: String
        var appPath: String
        var configuration: String
        var builtAt: Date
        var hasDSYM: Bool
        var dsymPath: String?
        var destination: Destination
        var isPhysicalDevice: Bool
        var requiresAllowDevice: Bool
        var isReady: Bool
        var runningPID: Int32?

        init(_ target: RecordTarget) {
            buildID = target.buildID
            appName = target.build.displayName
            bundleID = target.build.bundleID
            appPath = target.build.appPath
            configuration = target.build.configuration
            builtAt = target.build.modifiedAt
            hasDSYM = target.build.dsymPath != nil
            dsymPath = target.build.dsymPath
            destination = Destination(target.destination)
            isPhysicalDevice = !target.destination.isSimulator
            requiresAllowDevice = isPhysicalDevice
            isReady = target.destination.isReady
            runningPID = target.runningPID
        }
    }

    var targets: [Target]
    /// Every booted simulator and device found, including those without a paired build.
    var destinations: [Destination]
    var warnings: [String]

    init(_ discovery: DiscoveryResult) {
        targets = discovery.targets.map(Target.init)
        destinations = discovery.destinations.map(Destination.init)
        warnings = discovery.warnings
    }
}
