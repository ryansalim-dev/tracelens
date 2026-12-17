import Foundation

/// Maps source paths recorded in a trace (local or CI build paths) to files in a local repo.
///
/// A trace records the path the binary was built from, which may differ from where the repo
/// lives now. The resolver indexes the repo's files by name and picks the candidate sharing the
/// longest path suffix with the recorded path.
public final class RepoSourceResolver: @unchecked Sendable {
    public let repoRoot: URL
    private var index: [String: [String]]?
    private let lock = NSLock()

    private static let skippedDirectories: Set<String> = [
        ".git", ".build", "DerivedData", "Pods", "Carthage", "node_modules", ".swiftpm", "build", ".fixtures-raw", ".build-samples",
    ]

    public init(repoRoot: URL) {
        self.repoRoot = repoRoot.standardizedFileURL
    }

    /// Returns the matching file in the repo, if any.
    public func resolve(_ recordedPath: String) -> URL? {
        let fm = FileManager.default
        if recordedPath.hasPrefix(repoRoot.path + "/"), fm.fileExists(atPath: recordedPath) {
            return URL(fileURLWithPath: recordedPath)
        }
        let name = (recordedPath as NSString).lastPathComponent
        guard let candidates = fileIndex()[name], !candidates.isEmpty else { return nil }
        let recordedComponents = recordedPath.split(separator: "/").reversed()
        let best = candidates.max { a, b in
            commonSuffix(a, recordedComponents) < commonSuffix(b, recordedComponents)
        }
        return best.map { repoRoot.appendingPathComponent($0) }
    }

    /// Returns `radius` lines either side of `line` (1-based), numbered.
    public func snippet(for location: SourceLocation, radius: Int = 15) -> SourceSnippet? {
        guard location.line > 0, let url = resolve(location.path),
              let contents = try? String(contentsOf: url, encoding: .utf8) else { return nil }
        let lines = contents.components(separatedBy: "\n")
        guard location.line <= lines.count else { return nil }
        let start = max(1, location.line - radius)
        let end = min(lines.count, location.line + radius)
        let relative = url.path.hasPrefix(repoRoot.path + "/") ? String(url.path.dropFirst(repoRoot.path.count + 1)) : url.path
        return SourceSnippet(relativePath: relative, focusLine: location.line, startLine: start,
                             lines: Array(lines[(start - 1)..<end]))
    }

    private func commonSuffix(_ relative: String, _ recordedReversed: ReversedCollection<[Substring]>) -> Int {
        var count = 0
        for (a, b) in zip(relative.split(separator: "/").reversed(), recordedReversed) {
            guard a == b else { break }
            count += 1
        }
        return count
    }

    private func fileIndex() -> [String: [String]] {
        lock.lock()
        defer { lock.unlock() }
        if let index { return index }
        var built: [String: [String]] = [:]
        let fm = FileManager.default
        let rootPath = repoRoot.path
        if let enumerator = fm.enumerator(at: repoRoot, includingPropertiesForKeys: [.isDirectoryKey], options: [.skipsHiddenFiles]) {
            for case let url as URL in enumerator {
                let name = url.lastPathComponent
                if Self.skippedDirectories.contains(name) || name.hasSuffix(".xcodeproj") || name.hasSuffix(".trace") {
                    enumerator.skipDescendants()
                    continue
                }
                guard ["swift", "m", "mm", "c", "cc", "cpp", "h", "hpp"].contains(url.pathExtension) else { continue }
                let relative = String(url.standardizedFileURL.path.dropFirst(rootPath.count + 1))
                built[name, default: []].append(relative)
            }
        }
        index = built
        return built
    }
}

public struct SourceSnippet: Sendable, Codable, Hashable {
    public var relativePath: String
    public var focusLine: Int
    public var startLine: Int
    public var lines: [String]

    public var markdown: String {
        var out = ""
        for (offset, line) in lines.enumerated() {
            let number = startLine + offset
            out += "\(number == focusLine ? ">" : " ")\(String(format: "%5d", number)) \(line)\n"
        }
        return out
    }
}
