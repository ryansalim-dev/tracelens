import CryptoKit
import Foundation

/// Symbolicates traces without touching the original: `xctrace symbolicate` writes a cached copy
/// under `symbolicated/`, and analysis runs against that copy.
public struct SymbolicationService: Sendable {
    public var extractor: TraceExtractor
    public var runner: SubprocessRunning
    public var paths: StorePaths
    /// Below this app-frame ratio TraceLens shows the "Attach dSYM" banner.
    public var bannerThreshold: Double = 0.85

    public init(extractor: TraceExtractor, runner: SubprocessRunning = ProcessSubprocessRunner(), paths: StorePaths) {
        self.extractor = extractor
        self.runner = runner
        self.paths = paths
    }

    /// The cached symbolicated copy for a trace + dSYM pair (it may not exist yet).
    public func cachedCopyURL(for trace: URL, dsym: URL?) -> URL {
        let key = trace.standardizedFileURL.path + "|" + (dsym?.standardizedFileURL.path ?? "auto")
        let hash = SHA256.hash(data: Data(key.utf8)).prefix(8).map { String(format: "%02x", $0) }.joined()
        return paths.symbolicated.appendingPathComponent("\(trace.deletingPathExtension().lastPathComponent)-\(hash).trace")
    }

    /// Symbolicates into the cache (reusing an existing copy) and returns the copy's URL.
    public func symbolicate(trace: URL, dsym: URL?) async throws -> URL {
        let output = cachedCopyURL(for: trace, dsym: dsym)
        if FileManager.default.fileExists(atPath: output.path) { return output }
        try paths.createDirectories()
        _ = try await extractor.symbolicate(trace: trace, output: output, dsym: dsym)
        guard FileManager.default.fileExists(atPath: output.path) else {
            throw SubprocessError.nonZeroExit(command: "xctrace symbolicate", code: 1, output: "No symbolicated copy was written.")
        }
        return output
    }

    /// Looks for a dSYM matching `image` (by UUID) next to recent DerivedData builds.
    public func findDSYM(for image: BinaryImage, searchRoots: [URL]? = nil) async -> URL? {
        let fm = FileManager.default
        let roots = searchRoots ?? [fm.homeDirectoryForCurrentUser.appendingPathComponent("Library/Developer/Xcode/DerivedData")]
        let wanted = image.uuid.uppercased()
        var candidates: [URL] = []
        for root in roots {
            guard let projects = try? fm.contentsOfDirectory(at: root, includingPropertiesForKeys: nil) else { continue }
            for project in projects {
                let products = project.appendingPathComponent("Build/Products")
                guard let configs = try? fm.contentsOfDirectory(at: products, includingPropertiesForKeys: nil) else {
                    // The root itself may be a Products-style folder.
                    let direct = project.appendingPathComponent("\(image.name).app.dSYM")
                    if fm.fileExists(atPath: direct.path) { candidates.append(direct) }
                    continue
                }
                for config in configs {
                    for name in ["\(image.name).app.dSYM", "\(image.name).framework.dSYM", "\(image.name).dSYM"] {
                        let dsym = config.appendingPathComponent(name)
                        if fm.fileExists(atPath: dsym.path) { candidates.append(dsym) }
                    }
                }
            }
        }
        for dsym in candidates {
            if let result = try? await runner.run("/usr/bin/dwarfdump", ["--uuid", dsym.path], timeout: .seconds(30)),
               result.stdoutString.uppercased().contains(wanted) {
                return dsym
            }
        }
        return nil
    }
}
