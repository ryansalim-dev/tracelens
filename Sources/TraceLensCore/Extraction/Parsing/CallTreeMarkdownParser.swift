import Foundation

/// Parses `xctrace show ... --calltree <name> --format markdown` (and the profile tables inside
/// `xctrace triage` reports) into a `CallTreeNode` tree.
///
/// Expected columns (some optional): `is heaviest`, `tree level`, `ID`, `Library Name`,
/// a metric (`Weight` or `Duration`), its self metric, and `Symbol Names` last.
/// Frames are given tier `.system` here; `FrameClassifier` assigns real tiers afterwards.
public enum CallTreeMarkdownParser {
    public struct ParsedSymbol: Sendable, Hashable {
        public var name: String
        public var sourceLocation: SourceLocation?
        public var isInlined: Bool
    }

    /// Returns the synthetic root nodes (usually a single process node). Nil if no table is found
    /// or the table says "No Data".
    private struct Pending {
        var node: CallTreeNode
        var level: Int
    }

    public static func parse(_ text: some StringProtocol) -> [CallTreeNode]? {
        guard let table = MarkdownTable.parse(text), !table.rows.isEmpty else { return nil }
        let iHeaviest = table.columnIndex("is heaviest")
        guard let iLevel = table.columnIndex("tree level"),
              let iSymbol = table.columnIndex("Symbol Names") else { return nil }
        let iID = table.columnIndex("ID")
        let iLibrary = table.columnIndex("Library Name")
        let iMetric = table.columnIndex("Weight") ?? table.columnIndex("Duration")
        let iSelf = table.columnIndex("Self Weight") ?? table.columnIndex("Self Duration")

        var roots: [CallTreeNode] = []
        var stack: [Pending] = []

        func popTo(level: Int) {
            while let last = stack.last, last.level >= level {
                let finished = stack.removeLast()
                if stack.isEmpty {
                    roots.append(finished.node)
                } else {
                    stack[stack.count - 1].node.children.append(finished.node)
                }
            }
        }

        for (rowIndex, row) in table.rows.enumerated() {
            guard iLevel < row.count, iSymbol < row.count, let level = Int(row[iLevel].trimmingCharacters(in: .whitespaces)) else { continue }
            let total = iMetric.map { XCTraceValues.weightCell(row[$0]) } ?? (ms: 0, percent: nil)
            let selfCell = iSelf.map { XCTraceValues.weightCell(row[$0]) } ?? (ms: 0, percent: nil)
            let symbol = parseSymbol(row[iSymbol])
            let library = iLibrary.map { row[$0].trimmingCharacters(in: .whitespaces) } ?? ""
            let id = iID.map { row[$0].trimmingCharacters(in: .whitespaces) } ?? "row:\(rowIndex)"
            let heaviest = iHeaviest.map { row[$0].contains("*") } ?? false

            popTo(level: level)
            let threadName: String? = level == 2 ? symbol.name : stack.first(where: { $0.level == 2 })?.node.symbolName

            let node = CallTreeNode(
                id: id,
                symbolName: symbol.name,
                moduleName: library,
                tier: .system,
                totalTimeMs: total.ms,
                totalPercent: total.percent ?? 0,
                selfTimeMs: selfCell.ms,
                selfPercent: 0,
                sourceLocation: symbol.sourceLocation,
                threadName: level >= 2 ? threadName : nil,
                isInlined: symbol.isInlined,
                isOnHeaviestPath: heaviest
            )
            stack.append(Pending(node: node, level: level))
        }
        popTo(level: Int.min)
        guard !roots.isEmpty else { return nil }

        // Self percent relative to the root total.
        let rootTotal = roots.reduce(0) { $0 + $1.totalTimeMs }
        return roots.map { fillSelfPercent($0, rootTotal: rootTotal) }
    }

    private static func fillSelfPercent(_ node: CallTreeNode, rootTotal: Double) -> CallTreeNode {
        var copy = node
        copy.selfPercent = rootTotal > 0 ? node.selfTimeMs / rootTotal * 100 : 0
        copy.children = node.children.map { fillSelfPercent($0, rootTotal: rootTotal) }
        return copy
    }

    /// Splits `static Foo.bar() [inlined] (/path/File.swift:12) [disassembly]` into its parts.
    public static func parseSymbol(_ raw: some StringProtocol) -> ParsedSymbol {
        var text = raw.trimmingCharacters(in: .whitespaces)
        if text.hasSuffix(" [disassembly]") { text.removeLast(" [disassembly]".count) }
        var location: SourceLocation?
        // Trailing " (/abs/path/File.swift:12)": find the last " (/" and check for ":<digits>)".
        if text.hasSuffix(")"), let open = text.range(of: " (/", options: .backwards) {
            let inner = text[open.upperBound..<text.index(before: text.endIndex)]
            if let colon = inner.lastIndex(of: ":"), let line = Int(inner[inner.index(after: colon)...]), !inner.contains("(") {
                location = SourceLocation(path: "/" + String(inner[..<colon]), line: line)
                text = String(text[..<open.lowerBound])
            }
        }
        var inlined = false
        if text.hasSuffix(" [inlined]") {
            inlined = true
            text.removeLast(" [inlined]".count)
        }
        return ParsedSymbol(name: text, sourceLocation: location, isInlined: inlined)
    }
}

extension CallTreeNode {
    /// Depth-first visit of every node with its ancestor chain (root first, excluding the node).
    public func walk(_ visit: (_ node: CallTreeNode, _ ancestors: [CallTreeNode]) -> Void) {
        var path: [CallTreeNode] = []
        func recurse(_ node: CallTreeNode) {
            visit(node, path)
            path.append(node)
            for child in node.children { recurse(child) }
            path.removeLast()
        }
        recurse(self)
    }

    /// Returns a copy with `transform` applied to every node (children are transformed first).
    public func mapNodes(_ transform: (CallTreeNode) -> CallTreeNode) -> CallTreeNode {
        var copy = self
        copy.children = children.map { $0.mapNodes(transform) }
        return transform(copy)
    }

    /// The child path that follows the heaviest-stack markers (or the heaviest child).
    public var heaviestPath: [CallTreeNode] {
        var path: [CallTreeNode] = [leaf]
        var current = self
        while let next = current.children.first(where: \.isOnHeaviestPath)
                ?? current.children.max(by: { $0.totalTimeMs < $1.totalTimeMs }) {
            path.append(next.leaf)
            current = next
        }
        return path
    }

    /// Finds the thread node whose name starts with "Main Thread".
    public var mainThreadNode: CallTreeNode? {
        if symbolName.hasPrefix("Main Thread") { return self }
        return children.first { $0.symbolName.hasPrefix("Main Thread") }
    }

    public var nodeCount: Int { 1 + children.reduce(0) { $0 + $1.nodeCount } }
}
