import Foundation

/// User settings shared by the app and the CLI (`settings.json` in the store folder).
public struct TraceLensSettings: Sendable, Codable, Hashable {
    public var analysis = AnalysisSettings()
    public var export = ExportOptions()
    /// Local repository roots, keyed by process name (or bundle id).
    public var repoRoots: [String: String] = [:]
    /// Cache size cap for recorded traces and symbolicated copies, in bytes.
    public var cacheLimitBytes: Int64 = 2 * 1024 * 1024 * 1024

    public init() {}

    public static func load(from paths: StorePaths = .default) -> TraceLensSettings {
        guard let data = try? Data(contentsOf: paths.settings),
              let settings = try? JSONDecoder().decode(TraceLensSettings.self, from: data) else { return TraceLensSettings() }
        return settings
    }

    public func save(to paths: StorePaths = .default) throws {
        try paths.createDirectories()
        let encoder = JSONEncoder()
        encoder.outputFormatting = [.prettyPrinted, .sortedKeys]
        try encoder.encode(self).write(to: paths.settings, options: .atomic)
    }

    public func repoResolver(forProcess name: String?) -> RepoSourceResolver? {
        guard let name, let root = repoRoots[name] else { return nil }
        return RepoSourceResolver(repoRoot: URL(fileURLWithPath: root, isDirectory: true))
    }

    /// The engine that builds a Result's Agent Prompts, AI Export and digest, with the export
    /// options and the Source Root saved for the Result's process. The app and the CLI both use it,
    /// so their output matches.
    public func exportEngine(for trace: AnalyzedTrace) -> PromptAndExportEngine {
        PromptAndExportEngine(options: export, repoResolver: repoResolver(forProcess: trace.processName))
    }
}

extension AnalyzedTrace {
    /// The recorded process's name, as Source Roots are keyed in settings.
    public var processName: String? {
        scope.processTitle.map { ProcessTrack(title: $0).name }
    }
}

extension StorePaths {
    /// Total bytes used by recorded traces, digests and symbolicated copies.
    public func cacheUsageBytes() -> Int64 {
        var total: Int64 = 0
        let fm = FileManager.default
        for dir in [traces, digests, symbolicated] {
            guard let e = fm.enumerator(at: dir, includingPropertiesForKeys: [.fileSizeKey]) else { continue }
            for case let url as URL in e {
                total += Int64((try? url.resourceValues(forKeys: [.fileSizeKey]).fileSize) ?? 0)
            }
        }
        return total
    }

    /// Deletes symbolicated copies (they can be regenerated).
    public func clearSymbolicatedCache() throws {
        let fm = FileManager.default
        for url in (try? fm.contentsOfDirectory(at: symbolicated, includingPropertiesForKeys: nil)) ?? [] {
            try fm.removeItem(at: url)
        }
    }
}
