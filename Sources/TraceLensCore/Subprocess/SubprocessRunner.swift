import Foundation

public struct SubprocessResult: Sendable {
    public var exitCode: Int32
    public var stdout: Data
    public var stderr: Data

    public init(exitCode: Int32, stdout: Data, stderr: Data) {
        self.exitCode = exitCode
        self.stdout = stdout
        self.stderr = stderr
    }

    public var stdoutString: String { String(decoding: stdout, as: UTF8.self) }
    public var stderrString: String { String(decoding: stderr, as: UTF8.self) }
    /// xctrace prints most messages to stdout and some to stderr; callers often want both.
    public var combinedOutput: String { stdoutString + stderrString }
}

public enum SubprocessError: Error, LocalizedError, Sendable {
    case launchFailed(String)
    case timedOut(command: String)
    case nonZeroExit(command: String, code: Int32, output: String)

    public var errorDescription: String? {
        switch self {
        case .launchFailed(let message): "Could not launch the process: \(message)"
        case .timedOut(let command): "Timed out running: \(command)"
        case .nonZeroExit(let command, let code, let output):
            "\(command) failed with exit code \(code): \(output.prefix(600))"
        }
    }
}

/// Runs command-line tools. Abstracted so extraction can be tested against fixtures.
public protocol SubprocessRunning: Sendable {
    func run(_ executable: String, _ arguments: [String], timeout: Duration?) async throws -> SubprocessResult
}

extension SubprocessRunning {
    public func run(_ executable: String, _ arguments: [String]) async throws -> SubprocessResult {
        try await run(executable, arguments, timeout: .seconds(600))
    }

    /// Runs `xcrun <tool> <arguments>` and throws on a non-zero exit.
    public func xcrun(_ arguments: [String], timeout: Duration? = .seconds(600)) async throws -> SubprocessResult {
        let result = try await run("/usr/bin/xcrun", arguments, timeout: timeout)
        guard result.exitCode == 0 else {
            throw SubprocessError.nonZeroExit(
                command: "xcrun " + arguments.prefix(3).joined(separator: " "),
                code: result.exitCode,
                output: result.combinedOutput
            )
        }
        return result
    }
}

/// `Process`-backed runner. Reads stdout and stderr concurrently so large outputs never deadlock.
public struct ProcessSubprocessRunner: SubprocessRunning {
    public init() {}

    public func run(_ executable: String, _ arguments: [String], timeout: Duration?) async throws -> SubprocessResult {
        let process = Process()
        process.executableURL = URL(fileURLWithPath: executable)
        process.arguments = arguments
        let outPipe = Pipe()
        let errPipe = Pipe()
        process.standardOutput = outPipe
        process.standardError = errPipe
        process.standardInput = FileHandle.nullDevice

        let box = ProcessBox(process)
        return try await withTaskCancellationHandler {
            try await withCheckedThrowingContinuation { (continuation: CheckedContinuation<SubprocessResult, Error>) in
                let group = DispatchGroup()
                let collected = CollectedOutput()

                group.enter()
                DispatchQueue.global(qos: .userInitiated).async {
                    collected.setOut(outPipe.fileHandleForReading.readDataToEndOfFile())
                    group.leave()
                }
                group.enter()
                DispatchQueue.global(qos: .userInitiated).async {
                    collected.setErr(errPipe.fileHandleForReading.readDataToEndOfFile())
                    group.leave()
                }
                group.enter()
                process.terminationHandler = { _ in group.leave() }

                do {
                    try process.run()
                } catch {
                    continuation.resume(throwing: SubprocessError.launchFailed(error.localizedDescription))
                    return
                }

                var timeoutItem: DispatchWorkItem?
                if let timeout {
                    let item = DispatchWorkItem {
                        if process.isRunning {
                            collected.markTimedOut()
                            process.interrupt()
                            DispatchQueue.global().asyncAfter(deadline: .now() + 3) {
                                if process.isRunning { process.terminate() }
                            }
                        }
                    }
                    timeoutItem = item
                    let seconds = Double(timeout.components.seconds) + Double(timeout.components.attoseconds) / 1e18
                    DispatchQueue.global().asyncAfter(deadline: .now() + seconds, execute: item)
                }

                group.notify(queue: .global()) {
                    timeoutItem?.cancel()
                    if collected.timedOut {
                        continuation.resume(throwing: SubprocessError.timedOut(
                            command: ([executable] + arguments.prefix(3)).joined(separator: " ")))
                    } else {
                        continuation.resume(returning: SubprocessResult(
                            exitCode: process.terminationStatus, stdout: collected.out, stderr: collected.err))
                    }
                }
            }
        } onCancel: {
            box.interrupt()
        }
    }
}

private final class ProcessBox: @unchecked Sendable {
    let process: Process
    init(_ process: Process) { self.process = process }
    func interrupt() { if process.isRunning { process.interrupt() } }
}

private final class CollectedOutput: @unchecked Sendable {
    private let lock = NSLock()
    private var _out = Data()
    private var _err = Data()
    private var _timedOut = false

    func setOut(_ data: Data) { lock.withLock { _out = data } }
    func setErr(_ data: Data) { lock.withLock { _err = data } }
    func markTimedOut() { lock.withLock { _timedOut = true } }
    var out: Data { lock.withLock { _out } }
    var err: Data { lock.withLock { _err } }
    var timedOut: Bool { lock.withLock { _timedOut } }
}
