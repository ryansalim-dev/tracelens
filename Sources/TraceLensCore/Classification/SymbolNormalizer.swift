import Foundation

/// Normalizes symbol names so the same function matches across rebuilds, and extracts the
/// identifiers an agent can grep for.
public enum SymbolNormalizer {
    private static let closureIndex = Pattern(#"closure #\d+"#)
    private static let coldSuffix = Pattern(#"\s*\(?\.cold\.\d+\)?$"#)
    private static let cloneSuffix = Pattern(#"\s\[clone [^\]]*\]$"#)
    private static let addressLabel = Pattern(#"^0x[0-9a-fA-F]+ \((.+?) \+0x[0-9a-fA-F]+\)"#)
    private static let objcMethod = Pattern(#"^[-+]\[([A-Za-z_]\w*)(?:\(\w*\))? ([\w:]+)\]"#)

    private static let droppedPrefixes = [
        "specialized ", "merged ", "partial apply for ", "partial apply forwarder for ",
        "reabstraction thunk helper from ", "thunk for ", "@objc ", "outlined copy of ",
        "outlined destroy of ", "dispatch thunk of ", "implicit closure #", "@nonobjc ",
    ]

    /// A stable key: drops specialization, thunk and closure-index noise and `.cold.N` suffixes.
    public static func key(for symbol: String) -> String {
        var s = symbol
        var changed = true
        while changed {
            changed = false
            for prefix in droppedPrefixes where s.hasPrefix(prefix) {
                s.removeFirst(prefix.count)
                changed = true
            }
            if s.hasPrefix("generic specialization <"), let ofRange = s.range(of: "> of ") {
                s = String(s[ofRange.upperBound...])
                changed = true
            }
        }
        // "closure #12 in" -> "closure in"
        if s.contains("closure #") { s = closureIndex.replacing(in: s, with: "closure") }
        // ".cold.1" / " (.cold.1)" suffixes
        if s.contains(".cold.") { s = coldSuffix.replacing(in: s, with: "") }
        // Swift mangled-suffix noise like "Tm" / "TA" in demangled names.
        if s.contains("[clone ") { s = cloneSuffix.replacing(in: s, with: "") }
        return s.trimmingCharacters(in: .whitespaces)
    }

    /// Whether a symbol is an unsymbolicated address such as `0x1c09f1f2b` or
    /// `0x10ba0fb8c (TestBinary +0xa2fb97) <UUID>`.
    public static func isAddress(_ symbol: String) -> Bool {
        symbol.hasPrefix("0x") && symbol.dropFirst(2).prefix(while: { $0.isHexDigit }).count >= 4
    }

    /// The binary name inside an unsymbolicated label, e.g. `TestBinary` in
    /// `0x10ba0fb8c (TestBinary +0xa2fb97) <UUID>`.
    public static func binaryName(inAddressLabel symbol: String) -> String? {
        guard symbol.hasPrefix("0x"), let match = addressLabel.firstMatch(in: symbol) else { return nil }
        return match[1]
    }

    /// Identifiers useful for searching source: type names, method base names, C functions.
    ///
    ///     "specialized static FeedMapper.parseCartResponse(_:)" -> ["FeedMapper", "parseCartResponse"]
    ///     "closure #1 in closure #1 in HitchyCartApp.body.getter" -> ["HitchyCartApp", "body"]
    ///     "-[CartCell layoutSubviews]" -> ["CartCell", "layoutSubviews"]
    public static func searchTerms(for symbol: String) -> [String] {
        if isAddress(symbol) { return [] }
        var s = key(for: symbol)

        // Objective-C method
        if s.hasPrefix("-[") || s.hasPrefix("+["), let match = objcMethod.firstMatch(in: s), let cls = match[1], let sel = match[2] {
            let selector = sel.split(separator: ":").first.map(String.init) ?? sel
            return [cls, selector]
        }

        // Drop "X in conformance Y" -> keep both sides' identifiers later.
        var conformance: String?
        if let range = s.range(of: " in conformance ") {
            conformance = String(s[range.upperBound...])
            s = String(s[..<range.lowerBound])
        }
        // Peel nested "closure in" wrappers: use the outermost real function.
        while let range = s.range(of: " in ") , s.hasPrefix("closure") || s.hasPrefix("implicit closure") {
            s = String(s[range.upperBound...])
        }
        for prefix in ["protocol witness for ", "static ", "type metadata accessor for ", "lazy protocol witness table accessor for type "] where s.hasPrefix(prefix) {
            s.removeFirst(prefix.count)
        }
        // Remove generic parameter clauses and argument lists.
        s = removeBracketed(s, open: "<", close: ">")
        if let paren = s.firstIndex(of: "(") { s = String(s[..<paren]) }
        s = s.trimmingCharacters(in: .whitespaces)

        let noise: Set<String> = ["getter", "setter", "modify", "init", "deinit", "subscript", "body", "main", "callAsFunction", "_", "Swift"]
        let components = s.split(separator: ".").map(String.init).filter { !$0.isEmpty }
        var terms: [String] = []
        if components.count >= 2 {
            // Type (last capitalized component before the member) and member.
            let member = components.last!
            let owners = components.dropLast().filter { $0.first?.isUppercase == true || $0.first == "$" }
            if let owner = owners.last { terms.append(owner.trimmingCharacters(in: CharacterSet(charactersIn: "$"))) }
            if member == "getter" || member == "setter" || member == "modify", components.count >= 2 {
                let property = components[components.count - 2]
                if !noise.contains(property) || property == "body" { if !terms.contains(property) && property.first?.isLowercase == true { terms.append(property) } }
            } else if !noise.contains(member) {
                terms.append(member)
            }
        } else if let only = components.first, !noise.contains(only) {
            terms.append(only)
        }
        if let conformance {
            let type = conformance.split(separator: " ").first.map(String.init) ?? conformance
            if !terms.contains(type) { terms.append(type) }
        }
        return terms.filter { $0.count > 1 && $0.allSatisfy { $0.isLetter || $0.isNumber || $0 == "_" } }
    }

    private static func removeBracketed(_ s: String, open: Character, close: Character) -> String {
        var depth = 0
        var out = ""
        for ch in s {
            if ch == open { depth += 1; continue }
            if ch == close, depth > 0 { depth -= 1; continue }
            if depth == 0 { out.append(ch) }
        }
        return out
    }
}
