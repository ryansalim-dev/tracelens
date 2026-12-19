import Testing
import TraceLensCore

private func frame(_ name: String, _ tier: FrameTier, ms: Double = 10) -> CallTreeNode {
    CallTreeNode(id: name, symbolName: name, moduleName: tier == .unsymbolicated ? "App" : "Mod", tier: tier,
                 totalTimeMs: ms, totalPercent: ms / 10, selfTimeMs: 0, selfPercent: 0)
}

/// Rows written as short strings: a frame by its symbol, a collapsed run as "[N: a,b]".
private func describe(_ rows: [CallTreeDisplayRow<CallTreeNode>]) -> [String] {
    rows.map { row in
        switch row {
        case .frame(let node): node.symbolName
        case .collapsed(let run): "[\(run.count): \(run.frames.map(\.symbolName).joined(separator: ","))]"
        }
    }
}

@Suite("Call Tree: runs of unsymbolicated siblings collapse into one row")
struct CallTreeCollapseTests {
    @Test func aRunBetweenSymbolicatedFramesCollapses() {
        let children = [frame("main", .app), frame("0x1", .unsymbolicated), frame("0x2", .unsymbolicated),
                        frame("0x3", .unsymbolicated), frame("objc_msgSend", .system)]
        #expect(describe(CallTreePresentation.displayRows(for: children))
            == ["main", "[3: 0x1,0x2,0x3]", "objc_msgSend"])
    }

    @Test func aSingleUnsymbolicatedFrameStaysAFrame() {
        let children = [frame("main", .app), frame("0x1", .unsymbolicated), frame("objc_msgSend", .system)]
        #expect(describe(CallTreePresentation.displayRows(for: children)) == ["main", "0x1", "objc_msgSend"])
    }

    @Test func leadingAndTrailingRunsCollapse() {
        let children = [frame("0x1", .unsymbolicated), frame("0x2", .unsymbolicated), frame("main", .app),
                        frame("0x3", .unsymbolicated), frame("0x4", .unsymbolicated)]
        #expect(describe(CallTreePresentation.displayRows(for: children))
            == ["[2: 0x1,0x2]", "main", "[2: 0x3,0x4]"])
    }

    @Test func allUnsymbolicatedChildrenBecomeOneRow() {
        let children = [frame("0x1", .unsymbolicated), frame("0x2", .unsymbolicated), frame("0x3", .unsymbolicated)]
        #expect(describe(CallTreePresentation.displayRows(for: children)) == ["[3: 0x1,0x2,0x3]"])
    }

    @Test func eachRunIsKeyedByWhereItStartsAmongItsSiblings() {
        let children = [frame("0x1", .unsymbolicated), frame("0x2", .unsymbolicated), frame("main", .app),
                        frame("UIKit", .system), frame("0x3", .unsymbolicated), frame("0x4", .unsymbolicated)]
        let starts = CallTreePresentation.displayRows(for: children).compactMap { row -> Int? in
            if case .collapsed(let run) = row { run.startIndex } else { nil }
        }
        #expect(starts == [0, 4])
    }

    @Test func noChildrenGiveNoRows() {
        #expect(CallTreePresentation.displayRows(for: [CallTreeNode]()).isEmpty)
    }

    @Test func aCollapsedRunSumsItsSiblingsTimes() throws {
        let children = [frame("0x1", .unsymbolicated, ms: 30), frame("0x2", .unsymbolicated, ms: 12.5)]
        guard case .collapsed(let run) = try #require(CallTreePresentation.displayRows(for: children).first) else {
            Issue.record("expected a collapsed row"); return
        }
        #expect(run.totalTimeMs == 42.5)
        #expect(run.totalPercent == 4.25)
    }

    @Test func aCollapsedRunOfWrappedFramesKeepsItsTotalsWhenMappedToNodes() throws {
        struct Wrapped { let node: CallTreeNode }
        let children = [Wrapped(node: frame("0x1", .unsymbolicated, ms: 20)), Wrapped(node: frame("0x2", .unsymbolicated, ms: 5))]
        let rows = CallTreePresentation.displayRows(for: children) { $0.node.tier == .unsymbolicated }
        guard case .collapsed(let run) = try #require(rows.first) else { Issue.record("expected a collapsed row"); return }
        let nodes = run.map(\.node)
        #expect(nodes.startIndex == 0)
        #expect(nodes.totalTimeMs == 25)
    }
}

extension CallTreeCollapseTests {
    /// The module shown beside "N unsymbolicated frames": the run's first module by name, ignoring blank ones.
    @Test func aCollapsedRunNamesItsModule() {
        func unsymbolicated(_ name: String, module: String) -> CallTreeNode {
            CallTreeNode(id: name, symbolName: name, moduleName: module, tier: .unsymbolicated,
                         totalTimeMs: 1, totalPercent: 1, selfTimeMs: 0, selfPercent: 0)
        }
        func run(_ frames: [CallTreeNode]) -> CollapsedFrames<CallTreeNode>? {
            for case .collapsed(let run) in CallTreePresentation.displayRows(for: frames) { return run }
            return nil
        }
        let mixed = run([unsymbolicated("0x1", module: "Zeta"), unsymbolicated("0x2", module: ""),
                         unsymbolicated("0x3", module: "HitchyCart")])
        #expect(mixed?.moduleName == "HitchyCart")
        let blank = run([unsymbolicated("0x1", module: ""), unsymbolicated("0x2", module: "")])
        #expect(blank != nil)
        #expect(blank?.moduleName == nil)
    }
}
