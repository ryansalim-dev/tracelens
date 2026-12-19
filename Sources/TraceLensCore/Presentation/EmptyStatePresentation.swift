import Foundation

/// What the empty state (no Result open) shows besides its Record and Import actions.
public enum EmptyStatePresentation {
    /// One recent Result to reopen.
    public struct RecentResult: Sendable, Hashable, Identifiable {
        public var id: String { record.resultID }
        public let record: TraceResultRecord
        public var title: String { record.label }
        /// "checkout · HitchyCart · 25.9s": Flow, process and duration, each when known.
        public var detail: String {
            [record.flowLabel, record.processName, "\(Formatting.number(record.durationSeconds))s"]
                .compactMap { $0 }
                .joined(separator: " · ")
        }
    }

    /// The newest Results, at most `limit`. Scoped Results that nest under a whole-trace Result in Results History
    /// are left out (reopen them from the sidebar); a scoped Result whose whole-trace Result is gone is listed.
    public static func recentResults(from records: [TraceResultRecord], limit: Int = 6) -> [RecentResult] {
        ResultsHistory.groups(from: records)
            .flatMap(\.entries)
            .map(\.record)
            .sorted { $0.createdAt > $1.createdAt }
            .prefix(limit)
            .map { RecentResult(record: $0) }
    }
}
