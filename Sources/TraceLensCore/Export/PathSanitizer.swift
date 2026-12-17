import Foundation

/// Removes personal path prefixes from exported text. On by default.
///
/// Paths inside an attached repository become repo-relative (`Sources/Cart/CartView.swift`).
/// Other home-directory paths have `/Users/<name>` replaced with `~`.
public struct PathSanitizer: Sendable, Hashable {
    private static let homePattern = Pattern(#"/(?:Users|home)/[^/\s"'`)]+"#)

    public var enabled: Bool
    public var repoRoot: String?

    public init(enabled: Bool = true, repoRoot: String? = nil) {
        self.enabled = enabled
        self.repoRoot = repoRoot.map { $0.hasSuffix("/") ? String($0.dropLast()) : $0 }
    }

    public func path(_ path: String) -> String {
        guard enabled else { return path }
        if let repoRoot, path.hasPrefix(repoRoot + "/") {
            return String(path.dropFirst(repoRoot.count + 1))
        }
        return text(path)
    }

    /// Replaces every `/Users/<name>` occurrence in free text.
    public func text(_ text: String) -> String {
        guard enabled else { return text }
        var result = text
        if let repoRoot { result = result.replacingOccurrences(of: repoRoot + "/", with: "") }
        if result.contains("/Users/") || result.contains("/home/") {
            result = Self.homePattern.replacing(in: result, with: "~")
        }
        return result
    }
}
