import Foundation

/// How Settings shows a module prefix list (`ClassificationSettings.appModulePrefixes` and friends):
/// one comma-separated text field.
public enum ModulePrefixList {
    /// The prefixes typed into the field: split on commas, trimmed, empties dropped.
    public static func parse(_ text: String) -> [String] {
        text.split(separator: ",").map { $0.trimmingCharacters(in: .whitespaces) }.filter { !$0.isEmpty }
    }

    /// The field's text for a stored list.
    public static func text(_ prefixes: [String]) -> String {
        prefixes.joined(separator: ", ")
    }
}

/// How the "CLI & Agent Skill" tab shows one link (the `tracelens` command or the agent skill).
public struct CLILinkPresentation: Equatable, Sendable {
    /// Short status, e.g. "Installed" or "Broken link".
    public let summary: String
    /// The link path, or what's wrong with it and how to fix it.
    public let detail: String
    /// Positive when installed, Info when simply absent, Severe when something blocks or breaks it.
    public let tone: SeverityTone

    public init(link: String, state: CLIInstaller.LinkState) {
        switch state {
        case .notInstalled:
            (summary, detail, tone) = ("Not installed", link, .info)
        case .installed:
            (summary, detail, tone) = ("Installed", link, .positive)
        case .broken(let destination):
            (summary, detail, tone) = ("Broken link", "\(link) → \(destination) (missing). Re-install to fix.", .severe)
        case .differentApp(let destination):
            (summary, detail, tone) = ("Points at a different app", "\(link) → \(destination)", .severe)
        case .occupied:
            (summary, detail, tone) = ("Blocked by an existing file", "\(link) is a real file; move it away to install.", .severe)
        case .notBundled:
            (summary, detail, tone) = ("Not bundled yet", "This build of TraceLens doesn't include the skill.", .info)
        }
    }
}
