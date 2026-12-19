import Foundation
import Testing
@testable import TraceLensCore

/// A temp home folder and fake app bundles; never touches the real `~/.local/bin` or `~/.claude/skills`.
private final class InstallerSandbox {
    let base: URL
    let home: URL

    init() throws {
        base = FileManager.default.temporaryDirectory
            .appendingPathComponent("tracelens-installer-\(UUID().uuidString)", isDirectory: true)
            .resolvingSymlinksInPath()
        home = base.appendingPathComponent("home", isDirectory: true)
        try FileManager.default.createDirectory(at: home, withIntermediateDirectories: true)
    }

    deinit { try? FileManager.default.removeItem(at: base) }

    var binLink: URL { home.appendingPathComponent(".local/bin/tracelens") }
    var skillLink: URL { home.appendingPathComponent(".claude/skills/tracelens") }
    var binFolder: String { home.appendingPathComponent(".local/bin").path }

    /// A fake `.app` with an executable `tracelens` helper and, optionally, a bundled skill folder.
    @discardableResult
    func makeApp(named name: String = "TraceLens.app", withSkill: Bool = true) throws -> URL {
        let app = base.appendingPathComponent("Apps/\(name)", isDirectory: true)
        let layout = CLIInstaller.BundleLayout(appBundle: app)
        let fm = FileManager.default
        try fm.createDirectory(at: layout.executable.deletingLastPathComponent(), withIntermediateDirectories: true)
        try Data("#!/bin/sh\necho \"tracelens from \(name)\"\n".utf8).write(to: layout.executable)
        try fm.setAttributes([.posixPermissions: 0o755], ofItemAtPath: layout.executable.path)
        if withSkill {
            try fm.createDirectory(at: layout.skillFolder, withIntermediateDirectories: true)
            try Data("# tracelens skill\n".utf8).write(to: layout.skillFolder.appendingPathComponent("SKILL.md"))
        }
        return app
    }

    func installer(for app: URL, path: String? = nil) -> CLIInstaller {
        CLIInstaller(appBundle: app, homeDirectory: home, searchPath: path ?? "/usr/bin:/bin:\(binFolder)")
    }

    func destination(of link: URL) throws -> String {
        try FileManager.default.destinationOfSymbolicLink(atPath: link.path)
    }
}

@Suite("CLI installer")
struct CLIInstallerTests {
    @Test func freshHomeReportsNotInstalled() throws {
        let sandbox = try InstallerSandbox()
        let status = sandbox.installer(for: try sandbox.makeApp()).status()
        #expect(status.cli == .notInstalled)
        #expect(status.skill == .notInstalled)
        #expect(!status.isInstalled)
        #expect(status.needsInstall)
    }

    @Test func freshInstallCreatesWorkingLinksIntoTheBundle() throws {
        let sandbox = try InstallerSandbox()
        let app = try sandbox.makeApp()
        let installer = sandbox.installer(for: app)

        let status = try installer.install()

        #expect(status.cli == .installed)
        #expect(status.skill == .installed)
        #expect(status.isInstalled)
        #expect(!status.needsInstall)
        #expect(try sandbox.destination(of: sandbox.binLink) == CLIInstaller.BundleLayout(appBundle: app).executable.path)
        #expect(try sandbox.destination(of: sandbox.skillLink) == CLIInstaller.BundleLayout(appBundle: app).skillFolder.path)
        // The links resolve to real content.
        #expect(FileManager.default.isExecutableFile(atPath: sandbox.binLink.path))
        #expect(FileManager.default.fileExists(atPath: sandbox.skillLink.appendingPathComponent("SKILL.md").path))
    }

    @Test func installedCLIRunsThroughTheLink() async throws {
        let sandbox = try InstallerSandbox()
        try sandbox.installer(for: try sandbox.makeApp()).install()
        let result = try await ProcessSubprocessRunner().run(sandbox.binLink.path, [], timeout: .seconds(10))
        #expect(result.exitCode == 0)
        #expect(result.stdoutString == "tracelens from TraceLens.app\n")
    }

    @Test func reinstallIsIdempotent() throws {
        let sandbox = try InstallerSandbox()
        let installer = sandbox.installer(for: try sandbox.makeApp())
        try installer.install()
        let status = try installer.install()
        #expect(status.isInstalled)
        #expect(installer.status() == status)
    }

    @Test func movingTheAppReportsBrokenLinksAndReinstallRepairsThem() throws {
        let sandbox = try InstallerSandbox()
        let oldApp = try sandbox.makeApp()
        try sandbox.installer(for: oldApp).install()

        let newApp = sandbox.base.appendingPathComponent("Moved/TraceLens.app", isDirectory: true)
        try FileManager.default.createDirectory(at: newApp.deletingLastPathComponent(), withIntermediateDirectories: true)
        try FileManager.default.moveItem(at: oldApp, to: newApp)
        let installer = sandbox.installer(for: newApp)

        let broken = installer.status()
        #expect(broken.cli == .broken(destination: CLIInstaller.BundleLayout(appBundle: oldApp).executable.path))
        #expect(broken.skill == .broken(destination: CLIInstaller.BundleLayout(appBundle: oldApp).skillFolder.path))
        #expect(broken.needsInstall)

        let repaired = try installer.install()
        #expect(repaired.isInstalled)
        #expect(try sandbox.destination(of: sandbox.binLink) == CLIInstaller.BundleLayout(appBundle: newApp).executable.path)
    }

    @Test func linkIntoAnotherAppIsReportedAndReinstallTakesItOver() throws {
        let sandbox = try InstallerSandbox()
        let other = try sandbox.makeApp(named: "TraceLens Beta.app")
        let app = try sandbox.makeApp()
        try sandbox.installer(for: other).install()

        let installer = sandbox.installer(for: app)
        let status = installer.status()
        #expect(status.cli == .differentApp(destination: CLIInstaller.BundleLayout(appBundle: other).executable.path))
        #expect(status.skill == .differentApp(destination: CLIInstaller.BundleLayout(appBundle: other).skillFolder.path))
        #expect(status.needsInstall)

        #expect(try installer.install().isInstalled)
        #expect(try sandbox.destination(of: sandbox.binLink) == CLIInstaller.BundleLayout(appBundle: app).executable.path)
    }

    @Test func relativeLinkIntoTheBundleCountsAsInstalled() throws {
        let sandbox = try InstallerSandbox()
        let app = try sandbox.makeApp()
        let fm = FileManager.default
        try fm.createDirectory(at: sandbox.binLink.deletingLastPathComponent(), withIntermediateDirectories: true)
        try fm.createSymbolicLink(atPath: sandbox.binLink.path, withDestinationPath: "../../../Apps/TraceLens.app/Contents/Helpers/tracelens")
        #expect(sandbox.installer(for: app).status().cli == .installed)
    }

    @Test func realFileInTheWayIsNeverOverwritten() throws {
        let sandbox = try InstallerSandbox()
        let fm = FileManager.default
        try fm.createDirectory(at: sandbox.binLink.deletingLastPathComponent(), withIntermediateDirectories: true)
        try Data("my own script".utf8).write(to: sandbox.binLink)
        let installer = sandbox.installer(for: try sandbox.makeApp())

        #expect(installer.status().cli == .occupied)
        #expect(throws: CLIInstaller.InstallError.occupied(sandbox.binLink.path)) { try installer.install() }
        #expect(try String(contentsOf: sandbox.binLink, encoding: .utf8) == "my own script")
    }

    @Test func appWithoutBundledSkillInstallsOnlyTheCLI() throws {
        let sandbox = try InstallerSandbox()
        let installer = sandbox.installer(for: try sandbox.makeApp(withSkill: false))
        #expect(installer.status().skill == .notBundled)

        let status = try installer.install()
        #expect(status.cli == .installed)
        #expect(status.skill == .notBundled)
        #expect(status.isInstalled)
        #expect(!FileManager.default.fileExists(atPath: sandbox.skillLink.path))
    }

    @Test func translocatedAppRefusesToInstall() throws {
        let sandbox = try InstallerSandbox()
        let app = try sandbox.makeApp(named: "AppTranslocation/0A1B2C3D/d/TraceLens.app")
        let installer = sandbox.installer(for: app)

        #expect(installer.status().appIsTranslocated)
        #expect(throws: CLIInstaller.InstallError.appTranslocated) { try installer.install() }
        #expect(!FileManager.default.fileExists(atPath: sandbox.binLink.path))
        #expect(!sandbox.installer(for: try sandbox.makeApp()).status().appIsTranslocated)
    }

    @Test func appWithoutEmbeddedCLIRefusesToInstall() throws {
        let sandbox = try InstallerSandbox()
        let app = sandbox.base.appendingPathComponent("Apps/Empty.app", isDirectory: true)
        try FileManager.default.createDirectory(at: app, withIntermediateDirectories: true)
        let installer = sandbox.installer(for: app)
        #expect(throws: CLIInstaller.InstallError.executableMissing(CLIInstaller.BundleLayout(appBundle: app).executable.path)) {
            try installer.install()
        }
        #expect(!FileManager.default.fileExists(atPath: sandbox.binLink.path))
    }

    @Test(arguments: [
        ("/usr/bin:/bin", false),
        ("/usr/bin:{bin}", true),
        ("{bin}/:/usr/bin", true),
        ("/usr/bin:~/.local/bin", true),
        ("/usr/bin:$HOME/.local/bin", true),
        ("", false),
    ])
    func pathWarningWhenBinFolderIsNotOnPath(path: String, onPath: Bool) throws {
        let sandbox = try InstallerSandbox()
        let searchPath = path.replacingOccurrences(of: "{bin}", with: sandbox.binFolder)
        let status = sandbox.installer(for: try sandbox.makeApp(), path: searchPath).status()
        #expect(status.binFolderOnPath == onPath)
        #expect(status.binFolder == sandbox.binFolder)
    }

    @Test func loginShellPathIsReadBetweenMarkers() async throws {
        let runner = ScriptedRunner(stdout: "Welcome to zsh!\n__TRACELENS_PATH__/opt/homebrew/bin:/Users/me/.local/bin__TRACELENS_PATH__\n")
        let path = await CLIInstaller.loginShellPath(shell: "/bin/zsh", runner: runner)
        #expect(path == "/opt/homebrew/bin:/Users/me/.local/bin")
        #expect(runner.lastCall?.first == "/bin/zsh")
    }

    @Test func loginShellPathIsNilWhenTheShellFails() async throws {
        let runner = ScriptedRunner(stdout: "", exitCode: 1)
        #expect(await CLIInstaller.loginShellPath(shell: "/bin/zsh", runner: runner) == nil)
    }
}

private final class ScriptedRunner: SubprocessRunning, @unchecked Sendable {
    let result: SubprocessResult
    private let lock = NSLock()
    private var _lastCall: [String]?
    var lastCall: [String]? { lock.withLock { _lastCall } }

    init(stdout: String, exitCode: Int32 = 0) {
        result = SubprocessResult(exitCode: exitCode, stdout: Data(stdout.utf8), stderr: Data())
    }

    func run(_ executable: String, _ arguments: [String], timeout: Duration?) async throws -> SubprocessResult {
        lock.withLock { _lastCall = [executable] + arguments }
        return result
    }
}
