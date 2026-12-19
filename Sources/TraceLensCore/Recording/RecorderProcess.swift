import Darwin
import Foundation

/// The detached `xctrace record` process a Recording runs in: spawned in its own session,
/// checked for liveness, and interrupted to stop. Abstracted so the CLI can be tested
/// without starting xctrace.
public protocol RecorderProcessControl: Sendable {
    /// Spawns `executable` in a new session with stdout and stderr going to `log`; returns its pid.
    func spawnDetached(executable: String, arguments: [String], log: URL) throws -> Int32
    /// True while `pid` is a live recorder.
    func isAlive(_ pid: Int32) -> Bool
    /// Asks the recorder to stop and finalize its trace (SIGINT, never SIGKILL).
    func interrupt(_ pid: Int32)
}

/// The real xctrace process.
public struct LiveRecorderProcessControl: RecorderProcessControl {
    public init() {}

    /// Spawns in a new session (setsid) with stdout and stderr going to `log`.
    public func spawnDetached(executable: String, arguments: [String], log: URL) throws -> Int32 {
        var attr: posix_spawnattr_t?
        posix_spawnattr_init(&attr)
        defer { posix_spawnattr_destroy(&attr) }
        posix_spawnattr_setflags(&attr, Int16(POSIX_SPAWN_SETSID))

        var actions: posix_spawn_file_actions_t?
        posix_spawn_file_actions_init(&actions)
        defer { posix_spawn_file_actions_destroy(&actions) }
        posix_spawn_file_actions_addopen(&actions, 0, "/dev/null", O_RDONLY, 0)
        posix_spawn_file_actions_addopen(&actions, 1, log.path, O_WRONLY | O_CREAT | O_TRUNC, 0o644)
        posix_spawn_file_actions_adddup2(&actions, 1, 2)

        let argv: [UnsafeMutablePointer<CChar>?] = ([executable] + arguments).map { strdup($0) } + [nil]
        defer { argv.forEach { free($0) } }
        var pid: pid_t = 0
        let status = posix_spawn(&pid, executable, &actions, &attr, argv, environ)
        guard status == 0 else { throw RecordingError.startFailed(String(cString: strerror(status))) }
        return pid
    }

    /// True while `pid` is a live xctrace. Reaps it when it is our own child, so an
    /// exited child is not mistaken for a running one; checks the executable name so a
    /// reused pid from a stale Recording is not signalled.
    public func isAlive(_ pid: Int32) -> Bool {
        Self.isRecorderAlive(pid)
    }

    public func interrupt(_ pid: Int32) {
        _ = kill(pid, SIGINT)
    }

    public static func isRecorderAlive(_ pid: Int32) -> Bool {
        guard pid > 0 else { return false }
        var status: Int32 = 0
        let reaped = waitpid(pid, &status, WNOHANG)
        if reaped == pid { return false }
        if reaped == -1 && errno != ECHILD { return false }
        guard kill(pid, 0) == 0 || errno == EPERM else { return false }
        var buffer = [CChar](repeating: 0, count: Int(MAXPATHLEN))
        guard proc_pidpath(pid, &buffer, UInt32(buffer.count)) > 0 else { return true }
        let path = buffer.withUnsafeBufferPointer { String(cString: $0.baseAddress!) }
        return path.hasSuffix("/xctrace")
    }
}
