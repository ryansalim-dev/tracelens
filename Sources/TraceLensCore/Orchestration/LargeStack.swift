import Foundation

/// Runs CPU-bound, recursive work (call-tree parsing, classification, heuristics) on a thread
/// with a large stack. Call trees can be hundreds of frames deep, which overflows the 512 KB
/// stacks of Swift concurrency's cooperative threads in debug builds.
public enum LargeStack {
    public static let stackSize = 64 * 1024 * 1024

    public static func run<T: Sendable>(_ body: @escaping @Sendable () throws -> T) async throws -> T {
        try await withCheckedThrowingContinuation { continuation in
            let thread = Thread {
                do { continuation.resume(returning: try body()) } catch { continuation.resume(throwing: error) }
            }
            thread.stackSize = stackSize
            thread.qualityOfService = .userInitiated
            thread.name = "TraceLens.analysis"
            thread.start()
        }
    }

    public static func run<T: Sendable>(_ body: @escaping @Sendable () -> T) async -> T {
        await withCheckedContinuation { continuation in
            let thread = Thread { continuation.resume(returning: body()) }
            thread.stackSize = stackSize
            thread.qualityOfService = .userInitiated
            thread.name = "TraceLens.analysis"
            thread.start()
        }
    }
}
