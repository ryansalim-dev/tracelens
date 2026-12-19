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

    /// A time in seconds, to the millisecond by default ("5.899"): the one format for Hang starts and the
    /// Scope time fields. Scope windows pass `decimals: 1` ("5.2–9.0s") so the chip stays short.
    public static func seconds(_ nanoseconds: UInt64, decimals: Int = 3) -> String {
        number(Double(nanoseconds) / 1e9, decimals: decimals)
    }

    /// Seconds as nanoseconds, rounded to the nearest one and clamped at zero.
    public static func nanoseconds(fromSeconds seconds: Double) -> UInt64 {
        UInt64((max(0, seconds) * 1e9).rounded())
    }

    /// Typed seconds ("5.2", "5,2") as nanoseconds, rounded so "5.2" is exactly 5.2 s; nil for empty, negative
    /// or non-numeric text.
    public static func nanoseconds(parsingSeconds text: String) -> UInt64? {
        let trimmed = text.trimmingCharacters(in: .whitespaces).replacingOccurrences(of: ",", with: ".")
        guard !trimmed.isEmpty, let value = Double(trimmed), value >= 0, value.isFinite else { return nil }
        return nanoseconds(fromSeconds: value)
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
