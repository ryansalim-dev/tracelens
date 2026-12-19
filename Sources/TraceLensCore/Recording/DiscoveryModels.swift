import Foundation

/// Where a recording can run: a booted simulator or a connected physical device.
public struct RecordingDestination: Sendable, Codable, Hashable, Identifiable {
    public enum Kind: String, Sendable, Codable, Hashable { case simulator, device }
    public enum State: String, Sendable, Codable, Hashable { case booted, connected, offline }

    public var udid: String
    public var name: String
    public var osVersion: String
    public var kind: Kind
    public var state: State
    /// Physical devices only: nil when unknown.
    public var developerModeEnabled: Bool?
    public var model: String?

    public var id: String { udid }
    public var isSimulator: Bool { kind == .simulator }
    public var isReady: Bool { state != .offline && developerModeEnabled != false }

    public init(udid: String, name: String, osVersion: String, kind: Kind, state: State,
                developerModeEnabled: Bool? = nil, model: String? = nil) {
        self.udid = udid
        self.name = name
        self.osVersion = osVersion
        self.kind = kind
        self.state = state
        self.developerModeEnabled = developerModeEnabled
        self.model = model
    }

    public var displayName: String { "\(name) (\(osVersion))" }
}

/// An app bundle found in Xcode's DerivedData.
public struct DiscoveredBuild: Sendable, Codable, Hashable, Identifiable {
    public enum Platform: String, Sendable, Codable, Hashable {
        case iphonesimulator, iphoneos, other
    }

    public var appPath: String
    public var bundleID: String
    public var displayName: String
    public var executableName: String
    public var platform: Platform
    /// e.g. "Debug" from "Debug-iphonesimulator".
    public var configuration: String
    public var modifiedAt: Date
    public var dsymPath: String?

    public var id: String { appPath }
    public var appURL: URL { URL(fileURLWithPath: appPath) }
    /// The main executable inside the (flat, iOS-style) app bundle.
    public var executableURL: URL { appURL.appendingPathComponent(executableName) }

    public init(appPath: String, bundleID: String, displayName: String, executableName: String,
                platform: Platform, configuration: String, modifiedAt: Date, dsymPath: String?) {
        self.appPath = appPath
        self.bundleID = bundleID
        self.displayName = displayName
        self.executableName = executableName
        self.platform = platform
        self.configuration = configuration
        self.modifiedAt = modifiedAt
        self.dsymPath = dsymPath
    }
}

/// An app process already running on a destination.
public struct RunningApp: Sendable, Codable, Hashable {
    public var pid: Int32
    public var bundleID: String?
    public var name: String

    public init(pid: Int32, bundleID: String?, name: String) {
        self.pid = pid
        self.bundleID = bundleID
        self.name = name
    }
}

/// A recordable pairing of an app build with a destination, with a stable short id
/// such as `sim-hitchycart-iphone17pro` or `dev-myiphone-hitchycart`.
public struct RecordTarget: Sendable, Codable, Hashable, Identifiable {
    public var buildID: String
    public var destination: RecordingDestination
    public var build: DiscoveredBuild
    /// Set when the app is already running there, so the recording can attach.
    public var runningPID: Int32?

    public var id: String { buildID }

    public init(buildID: String, destination: RecordingDestination, build: DiscoveredBuild, runningPID: Int32? = nil) {
        self.buildID = buildID
        self.destination = destination
        self.build = build
        self.runningPID = runningPID
    }

    public var summary: String { "\(build.displayName) · \(destination.name)" }
}

/// What a discovery pass found, plus any tool that could not be queried.
public struct DiscoveryResult: Sendable, Codable, Hashable {
    public var destinations: [RecordingDestination]
    public var builds: [DiscoveredBuild]
    public var targets: [RecordTarget]
    public var warnings: [String]

    public init(destinations: [RecordingDestination] = [], builds: [DiscoveredBuild] = [],
                targets: [RecordTarget] = [], warnings: [String] = []) {
        self.destinations = destinations
        self.builds = builds
        self.targets = targets
        self.warnings = warnings
    }

    public func target(_ buildID: String) -> RecordTarget? {
        targets.first { $0.buildID == buildID }
    }
}
