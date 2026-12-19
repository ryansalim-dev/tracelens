import Foundation

/// Finds the Source Root for a directory: the enclosing git repository.
public enum SourceRootDetector {
    /// The nearest ancestor of `directory` (itself included) that holds a `.git` entry,
    /// either a folder or the file a linked worktree or submodule uses. `nil` outside a repository.
    public static func enclosingGitRepository(of directory: URL) -> URL? {
        let fm = FileManager.default
        // Walk path components, not `URL.deletingLastPathComponent()`: past `/` that keeps
        // appending `..` forever. The walk is bounded by the number of components.
        var components = directory.standardizedFileURL.pathComponents.filter { $0 != "/" }
        while true {
            let path = "/" + components.joined(separator: "/")
            if fm.fileExists(atPath: (path as NSString).appendingPathComponent(".git")) {
                return URL(fileURLWithPath: path, isDirectory: true)
            }
            if components.isEmpty { return nil }
            components.removeLast()
        }
    }
}
