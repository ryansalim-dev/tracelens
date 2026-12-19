import Foundation

/// What the app's debug `--snapshot <dir>` mode should capture, read from the launch arguments.
///
/// The app owns the list of shots (each a name plus how to put the window in that state); this decides
/// which of them run, in which appearances, and what each PNG is called.
public struct SnapshotRequest: Sendable, Equatable {
    public enum Appearance: String, Sendable, CaseIterable {
        case light
        case dark
    }

    /// The folder the PNGs are written to.
    public var directory: String
    /// Every shot is captured once per appearance, in this order.
    public var appearances: [Appearance]
    /// `--snapshot-only a,b`: shot names or groups to capture (nil = all). A group matches every shot
    /// named `<group>-…`, so `settings` covers `settings-modules`, `settings-cli` and so on.
    public var only: [String]?

    public init?(arguments: [String]) {
        guard let directory = Self.value(after: "--snapshot", in: arguments) else { return nil }
        self.directory = directory
        // `--snapshot-appearance light|dark|both` (default both).
        let appearance = Self.value(after: "--snapshot-appearance", in: arguments).flatMap(Appearance.init(rawValue:))
        self.appearances = appearance.map { [$0] } ?? Appearance.allCases
        self.only = Self.value(after: "--snapshot-only", in: arguments).map {
            $0.split(separator: ",").map { $0.trimmingCharacters(in: .whitespaces) }.filter { !$0.isEmpty }
        }
    }

    public func includes(_ shot: String) -> Bool {
        guard let only else { return true }
        return only.contains { shot == $0 || shot.hasPrefix($0 + "-") }
    }

    /// `findings-dark.png`, `settings-modules-light.png`, …
    public func fileName(for shot: String, appearance: Appearance) -> String {
        "\(shot)-\(appearance.rawValue).png"
    }

    private static func value(after flag: String, in arguments: [String]) -> String? {
        guard let i = arguments.firstIndex(of: flag), i + 1 < arguments.count else { return nil }
        return arguments[i + 1]
    }
}
