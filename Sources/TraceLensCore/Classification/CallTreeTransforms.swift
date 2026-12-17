import Foundation

extension CallTreeNode {
    /// An "app code only" view of the tree: system and unsymbolicated frames are removed, their
    /// self time is charged to the nearest kept ancestor, and their kept descendants are
    /// re-parented there (merging siblings with the same symbol). The process and thread nodes
    /// (the top two levels) are always kept. Run it on a large stack for very deep trees.
    public func appCodeOnly(keepThirdParty: Bool = true) -> CallTreeNode {
        func isKept(_ node: CallTreeNode, depth: Int) -> Bool {
            depth < 2 || node.tier == .app || (keepThirdParty && node.tier == .thirdParty)
        }

        /// Returns the kept nodes produced by `node` (itself, or its kept descendants) plus the
        /// self time to charge upward when `node` is removed.
        func transform(_ node: CallTreeNode, depth: Int) -> (kept: [CallTreeNode], chargedSelf: Double) {
            var keptChildren: [CallTreeNode] = []
            var charged = 0.0
            for child in node.children {
                let result = transform(child, depth: depth + 1)
                keptChildren.append(contentsOf: result.kept)
                charged += result.chargedSelf
            }
            if isKept(node, depth: depth) {
                var copy = node
                copy.children = merge(keptChildren)
                copy.selfTimeMs = node.selfTimeMs + charged
                return ([copy], 0)
            }
            return (keptChildren, node.selfTimeMs + charged)
        }

        func merge(_ nodes: [CallTreeNode]) -> [CallTreeNode] {
            var order: [String] = []
            var byKey: [String: CallTreeNode] = [:]
            for node in nodes {
                let key = node.rawSymbolKey + "|" + node.moduleName
                if var existing = byKey[key] {
                    existing.totalTimeMs += node.totalTimeMs
                    existing.totalPercent += node.totalPercent
                    existing.selfTimeMs += node.selfTimeMs
                    existing.selfPercent += node.selfPercent
                    existing.isOnHeaviestPath = existing.isOnHeaviestPath || node.isOnHeaviestPath
                    existing.children = merge(existing.children + node.children)
                    byKey[key] = existing
                } else {
                    order.append(key)
                    byKey[key] = node
                }
            }
            return order.compactMap { byKey[$0] }.sorted { $0.totalTimeMs > $1.totalTimeMs }
        }

        return transform(self, depth: 0).kept.first ?? self
    }
}
