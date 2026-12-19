import Foundation

/// What the sidebar's Results History shows: Results grouped by Flow.
public enum ResultsHistory {
    /// One Flow (or, without a Flow, one label) and its Results.
    public struct Group: Sendable, Hashable, Identifiable {
        public var id: String { title }
        public let title: String
        public let entries: [Entry]
    }

    /// One Result row, with the scoped Results of the same trace, Run and Process nested under it (newest first).
    public struct Entry: Sendable, Hashable, Identifiable {
        public var id: String { record.resultID }
        public let record: TraceResultRecord
        public let children: [TraceResultRecord]
    }

    public static func groups(from records: [TraceResultRecord]) -> [Group] {
        let newestFirst = records.sorted { $0.createdAt > $1.createdAt }
        // Scoped Results nest under the newest whole-trace Result of their trace, Run and Process.
        var parentID: [ParentKey: String] = [:]
        for record in newestFirst where !record.scope.hasTimeWindow && parentID[ParentKey(record)] == nil {
            parentID[ParentKey(record)] = record.resultID
        }
        var childrenByParent: [String: [TraceResultRecord]] = [:]
        var order: [String] = []
        var byKey: [String: [TraceResultRecord]] = [:]
        for record in newestFirst {
            if record.scope.hasTimeWindow, let parent = parentID[ParentKey(record)] {
                childrenByParent[parent, default: []].append(record)
                continue
            }
            let key = record.flowLabel ?? baseLabel(record.label)
            if byKey[key] == nil { order.append(key) }
            byKey[key, default: []].append(record)
        }
        return order.map { key in
            Group(title: key, entries: (byKey[key] ?? []).map { record in
                Entry(record: record, children: childrenByParent[record.resultID] ?? [])
            })
        }
    }

    /// A scoped Result's parent is the whole-trace Result of the same trace, Run and Process.
    private struct ParentKey: Hashable {
        let tracePath: String
        let runNumber: Int
        let processTitle: String?

        init(_ record: TraceResultRecord) {
            tracePath = record.tracePath
            runNumber = record.scope.runNumber
            processTitle = record.scope.processTitle
        }
    }

    /// Title for a scoped Result nested under its whole-trace Result: its window ("5.2–9.0s"), taken from the
    /// label's Scope suffix. A renamed Result keeps its label.
    public static func childTitle(for record: TraceResultRecord) -> String {
        let base = baseLabel(record.label)
        guard base != record.label else { return record.label }
        return String(record.label.dropFirst(base.count + 2).dropLast())
    }

    /// The label without a trailing Scope suffix such as `" [5.2–9.0s]"` (the rule `WorkspaceModel.baseLabel` uses).
    public static func baseLabel(_ label: String) -> String {
        if let bracket = label.range(of: " [", options: .backwards), label.hasSuffix("s]") {
            return String(label[..<bracket.lowerBound])
        }
        return label
    }
}
