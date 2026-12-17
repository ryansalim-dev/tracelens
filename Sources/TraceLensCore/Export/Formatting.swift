import Foundation

/// Locale-independent formatting for prompts, exports and the UI.
public enum Formatting {
    public static func ms(_ value: Double) -> String {
        if value == 0 { return "0ms" }
        if value >= 10_000 { return String(format: "%.1fs", locale: posix, value / 1000) }
        if value >= 1_000 { return String(format: "%.2fs", locale: posix, value / 1000) }
        if value >= 10 { return String(format: "%.0fms", locale: posix, value) }
        if value >= 1 { return String(format: "%.1fms", locale: posix, value) }
        return String(format: "%.2fms", locale: posix, value)
    }

    public static func percent(_ value: Double) -> String {
        String(format: value >= 10 ? "%.0f%%" : "%.1f%%", locale: posix, value)
    }

    public static func number(_ value: Double, decimals: Int = 1) -> String {
        String(format: "%.\(decimals)f", locale: posix, value)
    }

    /// Drops `specialized`, `static` and argument-label noise for headlines:
    /// "specialized static FeedMapper.parseCartResponse(_:)" -> "FeedMapper.parseCartResponse(_:)".
    public static func shortSymbol(_ symbol: String) -> String {
        var s = SymbolNormalizer.key(for: symbol)
        for prefix in ["static ", "protocol witness for "] where s.hasPrefix(prefix) { s.removeFirst(prefix.count) }
        if s.count > 90 { s = String(s.prefix(87)) + "..." }
        return s
    }

    private static let posix = Locale(identifier: "en_US_POSIX")
}
