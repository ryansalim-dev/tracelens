import Foundation

/// Parsers for the discovery tools' output (simctl, devicectl, xctrace list, launchctl).
public enum DiscoveryParsers {
    // MARK: simctl list devices --json

    /// `xcrun simctl list devices booted --json`. Only booted simulators are returned.
    public static func bootedSimulators(simctlJSON data: Data) throws -> [RecordingDestination] {
        struct Root: Decodable { let devices: [String: [Device]] }
        struct Device: Decodable {
            let udid: String
            let name: String
            let state: String
            let isAvailable: Bool?
        }
        let root = try JSONDecoder().decode(Root.self, from: data)
        var result: [RecordingDestination] = []
        for (runtime, devices) in root.devices {
            let version = osVersion(fromRuntime: runtime)
            for device in devices where device.state == "Booted" && device.isAvailable != false {
                result.append(RecordingDestination(udid: device.udid, name: device.name, osVersion: version,
                                                   kind: .simulator, state: .booted))
            }
        }
        return result.sorted { $0.name < $1.name }
    }

    /// "com.apple.CoreSimulator.SimRuntime.iOS-27-2" → "iOS 27.2";
    /// "…iOS-27-2-iPhone19-4" (device-specific runtime) → "iOS 27.2".
    static func osVersion(fromRuntime runtime: String) -> String {
        guard let last = runtime.split(separator: ".").last else { return runtime }
        let parts = last.split(separator: "-")
        guard let platform = parts.first else { return String(last) }
        let numbers = parts.dropFirst().prefix { Int($0) != nil }
        return numbers.isEmpty ? String(platform) : "\(platform) \(numbers.joined(separator: "."))"
    }

    // MARK: devicectl list devices --json-output

    /// `xcrun devicectl list devices --json-output <file>`. Physical devices only;
    /// devicectl also lists simulators (reality "simulated"), which are skipped.
    public static func physicalDevices(devicectlJSON data: Data) throws -> [RecordingDestination] {
        guard let root = try JSONSerialization.jsonObject(with: data) as? [String: Any],
              let result = root["result"] as? [String: Any],
              let devices = result["devices"] as? [[String: Any]] else { return [] }
        var out: [RecordingDestination] = []
        for device in devices {
            let props = device["properties"] as? [String: Any] ?? [:]
            let hardware = props["hardware"] as? [String: Any]
                ?? device["hardwareProperties"] as? [String: Any] ?? [:]
            guard (hardware["reality"] as? String) == "physical",
                  let udid = hardware["udid"] as? String else { continue }
            let state = props["state"] as? [String: Any] ?? [:]
            let legacy = device["deviceProperties"] as? [String: Any] ?? [:]
            let name = state["name"] as? String ?? legacy["name"] as? String ?? udid
            let software = props["software"] as? [String: Any] ?? [:]
            let version = (software["osVersionNumber"] as? [String: Any])?["stringValue"] as? String
                ?? legacy["osVersionNumber"] as? String ?? "?"
            let platform = hardware["platform"] as? String ?? "iOS"
            let connection = props["connection"] as? [String: Any]
                ?? device["connectionProperties"] as? [String: Any] ?? [:]
            let connectionState = (connection["state"] as? String) ?? (connection["tunnelState"] as? String) ?? ""
            let isConnected = ["connected", "available", "tunnelConnected"].contains(connectionState)
            var developerMode: Bool?
            if let mode = state["developerModeStatus"] as? [String: Any] {
                developerMode = mode["enabled"] != nil
            } else if let mode = legacy["developerModeStatus"] as? String {
                developerMode = mode == "enabled"
            }
            out.append(RecordingDestination(udid: udid, name: name, osVersion: "\(platform) \(version)", kind: .device,
                                            state: isConnected ? .connected : .offline,
                                            developerModeEnabled: developerMode,
                                            model: hardware["marketingName"] as? String))
        }
        return out.sorted { $0.name < $1.name }
    }

    // MARK: xctrace list devices

    /// Fallback for physical devices: `xcrun xctrace list devices`.
    /// Lines look like `Name (27.2.1) (UDID)` under "== Devices ==" or "== Devices Offline ==".
    /// The host Mac (no OS version) is skipped.
    public static func physicalDevices(xctraceList text: String) -> [RecordingDestination] {
        var section = ""
        var out: [RecordingDestination] = []
        for raw in text.split(separator: "\n") {
            let line = raw.trimmingCharacters(in: .whitespaces)
            if line.hasPrefix("==") { section = line; continue }
            guard section == "== Devices ==" || section == "== Devices Offline ==" else { continue }
            let groups = parenthesizedSuffixes(line)
            guard groups.count >= 2, let version = groups.first, let udid = groups.last else { continue }
            let name = String(line[..<line.range(of: "(\(version))", options: .backwards)!.lowerBound])
                .trimmingCharacters(in: .whitespaces)
            out.append(RecordingDestination(udid: udid, name: name, osVersion: "iOS \(version)", kind: .device,
                                            state: section == "== Devices ==" ? .connected : .offline))
        }
        return out
    }

    /// The trailing "(…)" groups of a line, in order: "A (1) (2)" → ["1", "2"].
    private static func parenthesizedSuffixes(_ line: String) -> [String] {
        var groups: [String] = []
        var rest = Substring(line)
        while rest.hasSuffix(")"), let open = rest.lastIndex(of: "(") {
            groups.insert(String(rest[rest.index(after: open)..<rest.index(before: rest.endIndex)]), at: 0)
            rest = rest[..<open].dropLast(while: { $0 == " " })
        }
        return groups
    }

    // MARK: running apps

    /// `xcrun simctl spawn <udid> launchctl list`: rows are "PID\tStatus\tLabel"; apps
    /// have labels like "UIKitApplication:com.example.App[1a2b][rb-legacy]".
    public static func runningSimulatorApps(launchctlList text: String) -> [RunningApp] {
        text.split(separator: "\n").compactMap { line in
            let cols = line.split(separator: "\t", omittingEmptySubsequences: false)
            guard cols.count >= 3, let pid = Int32(cols[0]), cols[2].hasPrefix("UIKitApplication:") else { return nil }
            let label = cols[2].dropFirst("UIKitApplication:".count)
            let bundleID = String(label.prefix { $0 != "[" })
            return RunningApp(pid: pid, bundleID: bundleID, name: bundleID.split(separator: ".").last.map(String.init) ?? bundleID)
        }
    }

    /// `xcrun devicectl device info processes --device <udid> --json-output <file>`.
    /// Only processes whose executable lives inside an app bundle are returned.
    public static func runningDeviceApps(devicectlJSON data: Data) -> [RunningApp] {
        guard let root = try? JSONSerialization.jsonObject(with: data) as? [String: Any],
              let result = root["result"] as? [String: Any],
              let processes = result["runningProcesses"] as? [[String: Any]] else { return [] }
        return processes.compactMap { process in
            guard let pid = (process["processIdentifier"] as? NSNumber)?.int32Value,
                  let executable = process["executable"] as? String,
                  executable.contains(".app/") else { return nil }
            let path = URL(string: executable)?.path ?? executable
            return RunningApp(pid: pid, bundleID: nil, name: URL(fileURLWithPath: path).lastPathComponent)
        }
    }

    // MARK: xctrace list instruments

    /// `xcrun xctrace list instruments`: one instrument name per line after a "== Instruments ==" header.
    public static func instruments(xctraceList text: String) -> Set<String> {
        Set(text.split(separator: "\n").map { $0.trimmingCharacters(in: .whitespaces) }
            .filter { !$0.isEmpty && !$0.hasPrefix("==") })
    }
}

extension Substring {
    fileprivate func dropLast(while predicate: (Character) -> Bool) -> Substring {
        var s = self
        while let last = s.last, predicate(last) { s = s.dropLast() }
        return s
    }
}
