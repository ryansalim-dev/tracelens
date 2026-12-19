/// One row of a node's children as the Call Tree shows them: a frame, or a run of consecutive unsymbolicated
/// siblings folded into one "N unsymbolicated frames" row so App Frames aren't buried.
public enum CallTreeDisplayRow<Frame> {
    case frame(Frame)
    case collapsed(CollapsedFrames<Frame>)
}

/// A run of consecutive unsymbolicated siblings, hidden behind one expandable row.
public struct CollapsedFrames<Frame> {
    /// Index of the run's first frame among its siblings; stable for a given child list, so it can key the row.
    public let startIndex: Int
    /// The hidden frames, in sibling order.
    public let frames: [Frame]

    public var count: Int { frames.count }

    /// The same run over transformed frames, e.g. view items back to their `CallTreeNode`s.
    public func map<T>(_ transform: (Frame) throws -> T) rethrows -> CollapsedFrames<T> {
        CollapsedFrames<T>(startIndex: startIndex, frames: try frames.map(transform))
    }
}

extension CollapsedFrames: Sendable where Frame: Sendable {}
extension CallTreeDisplayRow: Sendable where Frame: Sendable {}

public enum CallTreePresentation {
    /// A lone unsymbolicated frame stays a plain row: folding one frame into a summary row hides nothing.
    public static let minimumRun = 2

    /// Maps a node's children to display rows, collapsing each run of at least `minimumRun`
    /// consecutive unsymbolicated siblings.
    public static func displayRows<Frame>(for children: [Frame], isUnsymbolicated: (Frame) -> Bool) -> [CallTreeDisplayRow<Frame>] {
        var rows: [CallTreeDisplayRow<Frame>] = []
        var run: [Frame] = []
        var runStart = 0
        func flush() {
            if run.count >= minimumRun {
                rows.append(.collapsed(CollapsedFrames(startIndex: runStart, frames: run)))
            } else {
                rows.append(contentsOf: run.map { .frame($0) })
            }
            run = []
        }
        for (index, child) in children.enumerated() {
            if isUnsymbolicated(child) {
                if run.isEmpty { runStart = index }
                run.append(child)
            } else {
                flush()
                rows.append(.frame(child))
            }
        }
        flush()
        return rows
    }

    public static func displayRows(for children: [CallTreeNode]) -> [CallTreeDisplayRow<CallTreeNode>] {
        displayRows(for: children) { $0.tier == .unsymbolicated }
    }
}

extension CollapsedFrames where Frame == CallTreeNode {
    /// Combined weight of the hidden siblings, for the row's time column.
    public var totalTimeMs: Double { frames.reduce(0) { $0 + $1.totalTimeMs } }
    /// Combined share of the hidden siblings, for the row's percent column.
    public var totalPercent: Double { frames.reduce(0) { $0 + $1.totalPercent } }
    /// The module shown beside the row: the first of the hidden frames' modules by name, ignoring blank ones.
    public var moduleName: String? { Set(frames.map(\.moduleName)).filter { !$0.isEmpty }.min() }
}
