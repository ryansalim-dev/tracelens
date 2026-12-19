import Foundation

/// Finds booted simulators, connected devices and recent DerivedData builds, and pairs
/// them into recordable targets with stable short build ids.
public struct BuildDiscoveryService: Sendable {
    public var runner: any SubprocessRunning
    public var derivedDataRoot: URL
    /// Builds older than this are ignored.
    public var maxBuildAge: TimeInterval
    public var includePhysicalDevices: Bool

    public init(runner: any SubprocessRunning = ProcessSubprocessRunner(),
                derivedDataRoot: URL = BuildDiscoveryService.defaultDerivedData,
                maxBuildAge: TimeInterval = 60 * 60 * 24 * 30,
                includePhysicalDevices: Bool = true) {
        self.runner = runner
        self.derivedDataRoot = derivedDataRoot
        self.maxBuildAge = maxBuildAge
        self.includePhysicalDevices = includePhysicalDevices
    }

    public static var defaultDerivedData: URL {
        FileManager.default.homeDirectoryForCurrentUser
            .appendingPathComponent("Library/Developer/Xcode/DerivedData", isDirectory: true)
    }

    // MARK: Full pass

    public func discover(includeRunningApps: Bool = true) async -> DiscoveryResult {
        var warnings: [String] = []
        async let sims = simulators()
        async let devs = includePhysicalDevices ? devices() : .success([])
        let builds = scanBuilds()

        var destinations: [RecordingDestination] = []
        switch await sims {
        case .success(let list): destinations += list
        case .failure(let error): warnings.append("Could not list simulators: \(error.localizedDescription)")
        }
        switch await devs {
        case .success(let list): destinations += list
        case .failure(let error): warnings.append("Could not list devices: \(error.localizedDescription)")
        }

        var running: [String: [RunningApp]] = [:]
        if includeRunningApps {
            await withTaskGroup(of: (String, [RunningApp]).self) { group in
                for destination in destinations where destination.state != .offline {
                    group.addTask { (destination.udid, (try? await runningApps(on: destination)) ?? []) }
                }
                for await (udid, apps) in group { running[udid] = apps }
            }
        }
        let targets = Self.pair(destinations: destinations, builds: builds, running: running)
        return DiscoveryResult(destinations: destinations, builds: builds, targets: targets, warnings: warnings)
    }

    // MARK: Destinations

    public func simulators() async -> Result<[RecordingDestination], Error> {
        do {
            let output = try await runner.xcrun(["simctl", "list", "devices", "booted", "--json"])
            return .success(try DiscoveryParsers.bootedSimulators(simctlJSON: output.stdout))
        } catch {
            return .failure(error)
        }
    }

    /// Physical devices via devicectl, falling back to `xctrace list devices`.
    public func devices() async -> Result<[RecordingDestination], Error> {
        let file = FileManager.default.temporaryDirectory
            .appendingPathComponent("tracelens-devicectl-\(UUID().uuidString).json")
        defer { try? FileManager.default.removeItem(at: file) }
        if let _ = try? await runner.xcrun(["devicectl", "list", "devices", "--json-output", file.path], timeout: .seconds(30)),
           let data = try? Data(contentsOf: file),
           let list = try? DiscoveryParsers.physicalDevices(devicectlJSON: data) {
            return .success(list)
        }
        do {
            let output = try await runner.xcrun(["xctrace", "list", "devices"], timeout: .seconds(60))
            return .success(DiscoveryParsers.physicalDevices(xctraceList: output.combinedOutput))
        } catch {
            return .failure(error)
        }
    }

    public func runningApps(on destination: RecordingDestination) async throws -> [RunningApp] {
        switch destination.kind {
        case .simulator:
            let output = try await runner.xcrun(["simctl", "spawn", destination.udid, "launchctl", "list"], timeout: .seconds(20))
            return DiscoveryParsers.runningSimulatorApps(launchctlList: output.stdoutString)
        case .device:
            let file = FileManager.default.temporaryDirectory
                .appendingPathComponent("tracelens-processes-\(UUID().uuidString).json")
            defer { try? FileManager.default.removeItem(at: file) }
            _ = try await runner.xcrun(["devicectl", "device", "info", "processes", "--device", destination.udid,
                                        "--json-output", file.path], timeout: .seconds(30))
            return DiscoveryParsers.runningDeviceApps(devicectlJSON: try Data(contentsOf: file))
        }
    }

    // MARK: DerivedData

    /// Scans `DerivedData/*/Build/Products/<Config>-<platform>/*.app`, newest first,
    /// with the sibling `<App>.app.dSYM` when it exists.
    public func scanBuilds(now: Date = Date()) -> [DiscoveredBuild] {
        let fm = FileManager.default
        guard let projects = try? fm.contentsOfDirectory(at: derivedDataRoot, includingPropertiesForKeys: nil) else { return [] }
        var builds: [DiscoveredBuild] = []
        for project in projects {
            let products = project.appendingPathComponent("Build/Products", isDirectory: true)
            guard let configs = try? fm.contentsOfDirectory(at: products, includingPropertiesForKeys: nil) else { continue }
            for configDir in configs {
                let dirName = configDir.lastPathComponent
                guard let dash = dirName.lastIndex(of: "-") else { continue }
                let platformName = String(dirName[dirName.index(after: dash)...])
                let platform = DiscoveredBuild.Platform(rawValue: platformName) ?? .other
                guard platform != .other else { continue }
                let configuration = String(dirName[..<dash])
                guard let items = try? fm.contentsOfDirectory(at: configDir, includingPropertiesForKeys: [.contentModificationDateKey]) else { continue }
                for app in items where app.pathExtension == "app" {
                    guard let build = Self.readBuild(app: app, platform: platform, configuration: configuration),
                          now.timeIntervalSince(build.modifiedAt) <= maxBuildAge else { continue }
                    builds.append(build)
                }
            }
        }
        return builds.sorted { $0.modifiedAt > $1.modifiedAt }
    }

    static func readBuild(app: URL, platform: DiscoveredBuild.Platform, configuration: String) -> DiscoveredBuild? {
        let fm = FileManager.default
        let plistURL = app.appendingPathComponent("Info.plist")
        guard let data = try? Data(contentsOf: plistURL),
              let plist = try? PropertyListSerialization.propertyList(from: data, format: nil) as? [String: Any],
              let bundleID = plist["CFBundleIdentifier"] as? String,
              let executable = plist["CFBundleExecutable"] as? String else { return nil }
        // Skip test runners and extensions that ended up as top-level products.
        if bundleID.hasSuffix(".xctrunner") || app.lastPathComponent.hasSuffix("-Runner.app") { return nil }
        let binary = app.appendingPathComponent(executable)
        let modified = ((try? fm.attributesOfItem(atPath: binary.path))?[.modificationDate] as? Date)
            ?? ((try? fm.attributesOfItem(atPath: app.path))?[.modificationDate] as? Date) ?? .distantPast
        let name = plist["CFBundleDisplayName"] as? String ?? plist["CFBundleName"] as? String ?? executable
        let dsym = app.deletingLastPathComponent().appendingPathComponent(app.lastPathComponent + ".dSYM")
        return DiscoveredBuild(appPath: app.path, bundleID: bundleID, displayName: name, executableName: executable,
                               platform: platform, configuration: configuration, modifiedAt: modified,
                               dsymPath: fm.fileExists(atPath: dsym.path) ? dsym.path : nil)
    }

    // MARK: Pairing and ids

    /// Pairs each simulator build with each booted simulator and each device build with
    /// each device. When the same bundle was built more than once (Debug and Release, or
    /// two DerivedData folders), only the newest build is paired.
    public static func pair(destinations: [RecordingDestination], builds: [DiscoveredBuild],
                            running: [String: [RunningApp]] = [:]) -> [RecordTarget] {
        var newest: [String: DiscoveredBuild] = [:]
        for build in builds {
            let key = "\(build.platform.rawValue)|\(build.bundleID)"
            if let existing = newest[key], existing.modifiedAt >= build.modifiedAt { continue }
            newest[key] = build
        }
        let latest = newest.values.sorted { $0.modifiedAt > $1.modifiedAt }
        var targets: [RecordTarget] = []
        var used: Set<String> = []
        for destination in destinations {
            let platform: DiscoveredBuild.Platform = destination.isSimulator ? .iphonesimulator : .iphoneos
            for build in latest where build.platform == platform {
                var id = buildID(destination: destination, build: build)
                var n = 2
                while used.contains(id) { id = buildID(destination: destination, build: build) + "-\(n)"; n += 1 }
                used.insert(id)
                let pid = running[destination.udid]?.first {
                    $0.bundleID == build.bundleID || $0.name == build.executableName
                }?.pid
                targets.append(RecordTarget(buildID: id, destination: destination, build: build, runningPID: pid))
            }
        }
        return targets
    }

    /// `sim-<app>-<device>` for simulators, `dev-<device>-<app>` for devices.
    public static func buildID(destination: RecordingDestination, build: DiscoveredBuild) -> String {
        let app = slug(build.executableName)
        let device = slug(destination.name.replacingOccurrences(of: "Simulator", with: ""))
        return destination.isSimulator ? "sim-\(app)-\(device)" : "dev-\(device)-\(app)"
    }

    /// Lowercase ASCII letters and digits only: "Alex’s iPhone 17 Pro" → "alexsiphone17pro".
    public static func slug(_ text: String) -> String {
        let folded = text.folding(options: [.diacriticInsensitive, .caseInsensitive], locale: Locale(identifier: "en_US_POSIX"))
        let result = String(folded.lowercased().unicodeScalars.filter { ("a"..."z").contains($0) || ("0"..."9").contains($0) }.map(Character.init))
        return result.isEmpty ? "app" : String(result.prefix(32))
    }
}
