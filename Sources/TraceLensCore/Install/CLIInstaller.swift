import Foundation

/// Creates, checks and repairs the symlinks that put the app's bundled `tracelens` executable and
/// agent skill on the user's machine:
///
/// - `~/.local/bin/tracelens` → `<app>/Contents/Helpers/tracelens`
/// - `~/.claude/skills/tracelens` → `<app>/Contents/Resources/skill/tracelens` (once the skill is bundled)
///
/// Linking into the running app keeps the CLI and skill in step with the app, and needs no admin rights.
public struct CLIInstaller: Sendable {
    /// Where the CLI and skill live inside an app bundle.
    public struct BundleLayout: Sendable, Hashable {
        public var appBundle: URL

        public init(appBundle: URL) { self.appBundle = appBundle }

        /// `Contents/Helpers`, not `Contents/MacOS`: on a case-insensitive volume `tracelens` would clash with `TraceLens`.
        public var executable: URL { appBundle.appendingPathComponent("Contents/Helpers/tracelens") }
        public var skillFolder: URL { appBundle.appendingPathComponent("Contents/Resources/skill/tracelens", isDirectory: true) }

        /// macOS runs a downloaded app that hasn't been moved yet from a random, read-only
        /// `AppTranslocation` folder that disappears later, so links into it would break on their own.
        public var isTranslocated: Bool { appBundle.pathComponents.contains("AppTranslocation") }
    }

    /// The state of one link.
    public enum LinkState: Sendable, Hashable {
        /// Nothing at the link path.
        case notInstalled
        /// A link into this app bundle.
        case installed
        /// A link whose destination no longer exists, for example after the app was moved.
        case broken(destination: String)
        /// A working link into something other than this app bundle, such as another copy of TraceLens.
        case differentApp(destination: String)
        /// A real file or folder sits at the link path; the installer never replaces it.
        case occupied
        /// This app bundle doesn't contain the item, so there is nothing to link.
        case notBundled
    }

    public struct Status: Sendable, Hashable {
        public var cli: LinkState
        public var skill: LinkState
        /// `~/.local/bin`, where the CLI link goes.
        public var binFolder: String
        /// Whether `binFolder` is on the search path, so a new shell finds `tracelens`.
        public var binFolderOnPath: Bool
        /// The app runs from a temporary translocated copy; Install refuses until it's moved.
        public var appIsTranslocated: Bool

        /// Every bundled item is linked into this app.
        public var isInstalled: Bool {
            cli == .installed && (skill == .installed || skill == .notBundled)
        }

        /// Install (or Re-install) would change something.
        public var needsInstall: Bool { !isInstalled }
    }

    public enum InstallError: Error, LocalizedError, Sendable, Equatable {
        case executableMissing(String)
        case occupied(String)
        case appTranslocated

        public var errorDescription: String? {
            switch self {
            case .executableMissing(let path): "This copy of TraceLens has no bundled tracelens executable at \(path)."
            case .occupied(let path): "\(path) already exists and isn't a link. Move it away, then install again."
            case .appTranslocated: "macOS is running TraceLens from a temporary location. Move TraceLens to your Applications folder, open it again, then install."
            }
        }
    }

    public var layout: BundleLayout
    public var homeDirectory: URL
    /// A `PATH`-style list of folders; the login shell's, not the app's (see `loginShellPath`).
    public var searchPath: String

    public init(appBundle: URL, homeDirectory: URL, searchPath: String) {
        self.layout = BundleLayout(appBundle: appBundle)
        self.homeDirectory = homeDirectory
        self.searchPath = searchPath
    }

    public var binFolder: URL { homeDirectory.appendingPathComponent(".local/bin", isDirectory: true) }
    public var cliLink: URL { binFolder.appendingPathComponent("tracelens") }
    public var skillLink: URL { homeDirectory.appendingPathComponent(".claude/skills/tracelens") }

    public func status() -> Status {
        let fm = FileManager.default
        let skillBundled = fm.fileExists(atPath: layout.skillFolder.path)
        return Status(
            cli: state(of: cliLink, expected: layout.executable),
            skill: skillBundled ? state(of: skillLink, expected: layout.skillFolder) : .notBundled,
            binFolder: binFolder.path,
            binFolderOnPath: isOnSearchPath(binFolder),
            appIsTranslocated: layout.isTranslocated)
    }

    /// Creates or repairs both links. Replaces links (broken or into another app) but never real files.
    @discardableResult
    public func install() throws -> Status {
        let fm = FileManager.default
        guard !layout.isTranslocated else { throw InstallError.appTranslocated }
        guard fm.isExecutableFile(atPath: layout.executable.path) else {
            throw InstallError.executableMissing(layout.executable.path)
        }
        let skillBundled = fm.fileExists(atPath: layout.skillFolder.path)
        // Check both before touching either, so a conflict leaves nothing half-installed.
        for (link, bundled) in [(cliLink, true), (skillLink, skillBundled)] where bundled {
            if state(of: link, expected: link == cliLink ? layout.executable : layout.skillFolder) == .occupied {
                throw InstallError.occupied(link.path)
            }
        }
        try link(cliLink, to: layout.executable)
        if skillBundled { try link(skillLink, to: layout.skillFolder) }
        return status()
    }

    // MARK: - Links

    private func state(of link: URL, expected: URL) -> LinkState {
        let fm = FileManager.default
        guard let attributes = try? fm.attributesOfItem(atPath: link.path) else { return .notInstalled }
        guard attributes[.type] as? FileAttributeType == .typeSymbolicLink,
              let destination = try? fm.destinationOfSymbolicLink(atPath: link.path) else { return .occupied }
        let resolved = URL(fileURLWithPath: destination, relativeTo: link.deletingLastPathComponent()).standardizedFileURL
        guard fm.fileExists(atPath: resolved.path) else { return .broken(destination: destination) }
        let same = resolved.resolvingSymlinksInPath().path == expected.standardizedFileURL.resolvingSymlinksInPath().path
        return same ? .installed : .differentApp(destination: destination)
    }

    /// Points `link` at `destination`, replacing any existing link atomically.
    private func link(_ link: URL, to destination: URL) throws {
        let fm = FileManager.default
        let folder = link.deletingLastPathComponent()
        try fm.createDirectory(at: folder, withIntermediateDirectories: true)
        let staging = folder.appendingPathComponent(".\(link.lastPathComponent).\(UUID().uuidString)")
        try fm.createSymbolicLink(atPath: staging.path, withDestinationPath: destination.standardizedFileURL.path)
        guard rename(staging.path, link.path) == 0 else {
            let code = errno
            try? fm.removeItem(at: staging)
            throw CocoaError(.fileWriteUnknown, userInfo: [
                NSFilePathErrorKey: link.path,
                NSUnderlyingErrorKey: NSError(domain: NSPOSIXErrorDomain, code: Int(code)),
            ])
        }
    }

    // MARK: - PATH

    private func isOnSearchPath(_ folder: URL) -> Bool {
        let target = folder.standardizedFileURL.path
        return searchPath.split(separator: ":").contains { entry in
            var path = String(entry)
            for prefix in ["~", "$HOME", "${HOME}"] where path == prefix || path.hasPrefix(prefix + "/") {
                path = homeDirectory.path + path.dropFirst(prefix.count)
            }
            return URL(fileURLWithPath: path, isDirectory: true).standardizedFileURL.path == target
        }
    }

    private static let pathMarker = "__TRACELENS_PATH__"

    /// The `PATH` a new terminal window gets. An app launched from the Finder only has launchd's
    /// minimal `PATH`, so ask the user's login shell (interactive, so `.zshrc`/`.bashrc` count too).
    /// Returns nil if the shell fails or times out.
    public static func loginShellPath(shell: String, runner: any SubprocessRunning) async -> String? {
        let script = "printf '%s%s%s' \(pathMarker) \"$PATH\" \(pathMarker)"
        guard let result = try? await runner.run(shell, ["-ilc", script], timeout: .seconds(5)),
              result.exitCode == 0 else { return nil }
        let parts = result.stdoutString.components(separatedBy: pathMarker)
        guard parts.count >= 3 else { return nil }
        return parts[parts.count - 2]
    }
}
