import SwiftUI
import TraceLensCore

enum CallTreeMode: String, CaseIterable, Identifiable {
    case appOnly = "App Code"
    case full = "All Frames"
    case hotspots = "Inverted Hotspots"
    var id: String { rawValue }
}

/// A call-tree node with a path-based id (xctrace node ids are not unique across branches).
final class TreeItem: Identifiable, @unchecked Sendable {
    let id: String
    let node: CallTreeNode
    let depth: Int
    let children: [TreeItem]

    init(_ node: CallTreeNode, path: String = "0", depth: Int = 0) {
        id = path
        self.node = node.leaf
        self.depth = depth
        children = node.children
            .sorted { $0.totalTimeMs > $1.totalTimeMs }
            .enumerated()
            .map { TreeItem($0.element, path: "\(path).\($0.offset)", depth: depth + 1) }
    }

    /// Ids along the heaviest path, stopping where the time fans out below 30%.
    func heaviestPathIDs() -> Set<String> {
        var ids: Set<String> = []
        var current = self
        let root = max(totalTime, 0.001)
        while let next = current.children.first, next.node.totalTimeMs / root >= 0.3 {
            ids.insert(current.id)
            current = next
        }
        ids.insert(current.id)
        return ids
    }

    private var totalTime: Double { node.totalTimeMs }
}

/// One visible line of the flattened tree.
struct TreeLine: Identifiable {
    let item: TreeItem
    let isExpanded: Bool
    var id: String { item.id }
}

struct CallTreeView: View {
    let model: WorkspaceModel
    let trace: AnalyzedTrace
    @State private var mode: CallTreeMode = .appOnly
    @State private var root: TreeItem?
    @State private var expanded: Set<String> = []
    @State private var lines: [TreeLine] = []
    @State private var selection: TreeLine.ID?
    @State private var selectedHotspot: Hotspot.ID?
    @State private var search = ""
    @State private var selectedNode: CallTreeNode?

    var body: some View {
        HSplitView {
            VStack(spacing: 0) {
                HStack {
                    Picker("Mode", selection: $mode) {
                        ForEach(CallTreeMode.allCases) { Text($0.rawValue).tag($0) }
                    }
                    .pickerStyle(.segmented)
                    .labelsHidden()
                    .fixedSize()
                    Spacer()
                    if mode == .hotspots {
                        TextField("Filter symbols", text: $search)
                            .textFieldStyle(.roundedBorder)
                            .frame(maxWidth: 220)
                    }
                }
                .padding(.horizontal, 12)
                .padding(.vertical, 8)
                Divider()
                content
            }
            .frame(minWidth: 520)

            FrameInspector(model: model, node: selectedNode)
                .frame(minWidth: 260, idealWidth: 320, maxWidth: 420)
        }
        .task(id: TreeKey(resultPath: trace.tracePath, scope: trace.scope, mode: mode, analyzedAt: trace.analyzedAt)) {
            await rebuild()
        }
        .onChange(of: selection) { _, id in
            selectedNode = id.flatMap { id in lines.first { $0.id == id } }?.item.node
        }
        .onChange(of: selectedHotspot) { _, id in
            guard let hotspot = trace.hotspots.first(where: { $0.id == id }) else { return }
            selectedNode = CallTreeNode(id: hotspot.id, symbolName: hotspot.symbolName, moduleName: hotspot.moduleName,
                                        tier: hotspot.tier, totalTimeMs: hotspot.selfTimeMs, totalPercent: hotspot.selfPercent,
                                        selfTimeMs: hotspot.selfTimeMs, selfPercent: hotspot.selfPercent,
                                        sourceLocation: hotspot.sourceLocation)
        }
    }

    @ViewBuilder
    private var content: some View {
        if trace.callTree == nil {
            ContentUnavailableView("No call tree", systemImage: "list.bullet.indent",
                                   description: Text("This trace has no Time Profiler data."))
        } else if mode == .hotspots {
            HotspotTable(hotspots: filteredHotspots, selection: $selectedHotspot)
        } else {
            List(lines, selection: $selection) { line in
                CallTreeRowView(item: line.item, isExpanded: line.isExpanded) { toggle(line.item) }
                    .contextMenu { FrameContextMenu(model: model, node: line.item.node) }
            }
            .listStyle(.inset)
            .onKeyPress(.rightArrow) { setSelected(expanded: true) }
            .onKeyPress(.leftArrow) { setSelected(expanded: false) }
            .environment(\.defaultMinListRowHeight, 22)
        }
    }

    private var filteredHotspots: [Hotspot] {
        let list = mode == .hotspots ? trace.hotspots : []
        guard !search.isEmpty else { return list }
        return list.filter { $0.symbolName.localizedCaseInsensitiveContains(search) || $0.moduleName.localizedCaseInsensitiveContains(search) }
    }

    private func rebuild() async {
        guard let tree = trace.callTree, mode != .hotspots else { root = nil; lines = []; return }
        let currentMode = mode
        let built = await LargeStack.run { () -> TreeItem in
            TreeItem(currentMode == .appOnly ? tree.appCodeOnly() : tree)
        }
        root = built
        expanded = built.heaviestPathIDs()
        selection = nil
        relayout()
    }

    private func toggle(_ item: TreeItem) {
        if expanded.contains(item.id) { expanded.remove(item.id) } else { expanded.insert(item.id) }
        relayout()
    }

    private func setSelected(expanded value: Bool) -> KeyPress.Result {
        guard let id = selection, let line = lines.first(where: { $0.id == id }), !line.item.children.isEmpty else { return .ignored }
        if value { expanded.insert(id) } else { expanded.remove(id) }
        relayout()
        return .handled
    }

    private func relayout() {
        guard let root else { lines = []; return }
        var result: [TreeLine] = []
        var stack: [TreeItem] = [root]
        while let item = stack.popLast() {
            let open = expanded.contains(item.id)
            result.append(TreeLine(item: item, isExpanded: open))
            if open { stack.append(contentsOf: item.children.reversed()) }
        }
        lines = result
    }
}

private struct TreeKey: Hashable {
    let resultPath: String
    let scope: TraceScope
    let mode: CallTreeMode
    let analyzedAt: Date
}

private struct CallTreeRowView: View {
    let item: TreeItem
    let isExpanded: Bool
    let toggle: () -> Void

    private var node: CallTreeNode { item.node }

    var body: some View {
        HStack(spacing: 8) {
            Text(Formatting.ms(node.totalTimeMs))
                .font(.caption.monospaced())
                .frame(width: 64, alignment: .trailing)
            Text(Formatting.percent(node.totalPercent))
                .font(.caption.monospaced())
                .foregroundStyle(.secondary)
                .frame(width: 44, alignment: .trailing)
            Text(node.selfTimeMs > 0 ? Formatting.ms(node.selfTimeMs) : "")
                .font(.caption.monospaced())
                .foregroundStyle(.tertiary)
                .frame(width: 56, alignment: .trailing)
            Button(action: toggle) {
                Image(systemName: "chevron.right")
                    .rotationEffect(.degrees(isExpanded ? 90 : 0))
                    .font(.caption2.weight(.semibold))
                    .frame(width: 12)
            }
            .buttonStyle(.plain)
            .opacity(item.children.isEmpty ? 0 : 1)
            .padding(.leading, CGFloat(min(item.depth, 40)) * 12)
            TierBadge(tier: node.tier)
                .opacity(node.moduleName.isEmpty ? 0 : 1)
            Text(node.symbolName)
                .font(.callout.monospaced())
                .fontWeight(node.tier == .app ? .semibold : .regular)
                .foregroundStyle(node.tier == .system || node.tier == .unsymbolicated ? .secondary : .primary)
                .lineLimit(1)
                .truncationMode(.middle)
            if !node.moduleName.isEmpty {
                Text(node.moduleName)
                    .font(.caption)
                    .foregroundStyle(.tertiary)
                    .lineLimit(1)
            }
        }
    }
}

private struct HotspotTable: View {
    let hotspots: [Hotspot]
    @Binding var selection: Hotspot.ID?

    var body: some View {
        Table(hotspots, selection: $selection) {
            TableColumn("Self") { Text(Formatting.ms($0.selfTimeMs)).monospacedDigit() }
                .width(70)
            TableColumn("%") { Text(Formatting.percent($0.selfPercent)).monospacedDigit().foregroundStyle(.secondary) }
                .width(50)
            TableColumn("Main") { Text($0.mainThreadSelfTimeMs > 0 ? Formatting.ms($0.mainThreadSelfTimeMs) : "–").monospacedDigit() }
                .width(70)
            TableColumn("Symbol") { h in
                HStack(spacing: 6) {
                    TierBadge(tier: h.tier)
                    Text(h.symbolName).font(.callout.monospaced()).lineLimit(1).truncationMode(.middle)
                }
            }
            TableColumn("Called From (App)") { h in
                Text(h.topAppCaller.map { Formatting.shortSymbol($0.symbolName) } ?? "")
                    .font(.caption.monospaced()).foregroundStyle(.secondary).lineLimit(1)
            }
            TableColumn("Module") { Text($0.moduleName).foregroundStyle(.secondary) }
                .width(min: 80, ideal: 140)
        }
    }
}

struct FrameContextMenu: View {
    let model: WorkspaceModel
    let node: CallTreeNode

    var body: some View {
        Button("Copy Symbol") { model.copy(node.symbolName) }
        if !node.moduleName.isEmpty {
            Divider()
            Menu("Classify Module \"\(node.moduleName)\"") {
                Button("As App Code") { Task { await model.setOverride(module: node.moduleName, tier: .app) } }
                Button("As 3rd-Party SDK") { Task { await model.setOverride(module: node.moduleName, tier: .thirdParty) } }
                Button("As Apple System") { Task { await model.setOverride(module: node.moduleName, tier: .system) } }
                if model.settings.analysis.classification.moduleOverrides[node.moduleName] != nil {
                    Divider()
                    Button("Use Automatic Classification") { Task { await model.setOverride(module: node.moduleName, tier: nil) } }
                }
            }
        }
    }
}

/// Details for the selected frame, with source context when a repo is linked.
struct FrameInspector: View {
    let model: WorkspaceModel
    let node: CallTreeNode?

    var body: some View {
        ScrollView {
            if let node {
                VStack(alignment: .leading, spacing: 12) {
                    Text(node.symbolName)
                        .font(.callout.monospaced().weight(.semibold))
                        .textSelection(.enabled)
                    Grid(alignment: .leading, horizontalSpacing: 10, verticalSpacing: 4) {
                        GridRow { Text("Tier").foregroundStyle(.secondary); Text(node.tier.displayName) }
                        GridRow { Text("Module").foregroundStyle(.secondary); Text(node.moduleName.isEmpty ? "–" : node.moduleName) }
                        GridRow { Text("Total").foregroundStyle(.secondary); Text("\(Formatting.ms(node.totalTimeMs)) (\(Formatting.percent(node.totalPercent)))") }
                        GridRow { Text("Self").foregroundStyle(.secondary); Text(Formatting.ms(node.selfTimeMs)) }
                        if let thread = node.threadName {
                            GridRow { Text("Thread").foregroundStyle(.secondary); Text(thread) }
                        }
                        if let location = node.sourceLocation {
                            GridRow {
                                Text("Source").foregroundStyle(.secondary)
                                Text("\(location.fileName)\(location.line > 0 ? ":\(location.line)" : "")")
                            }
                        }
                    }
                    .font(.callout)
                    let terms = SymbolNormalizer.searchTerms(for: node.symbolName)
                    if !terms.isEmpty {
                        Text("Search: " + terms.joined(separator: ", "))
                            .font(.caption.monospaced())
                            .foregroundStyle(.secondary)
                            .textSelection(.enabled)
                    }
                    SourceContext(model: model, location: node.sourceLocation)
                }
                .padding(14)
                .frame(maxWidth: .infinity, alignment: .leading)
            } else {
                Text("Select a frame to inspect it.")
                    .foregroundStyle(.secondary)
                    .padding(20)
            }
        }
    }
}

private struct SourceContext: View {
    let model: WorkspaceModel
    let location: SourceLocation?

    var body: some View {
        if let location, location.line > 0 {
            if model.hasRepo, let snippet = model.exportEngine.repoResolver?.snippet(for: location, radius: 15) {
                VStack(alignment: .leading, spacing: 4) {
                    Text(snippet.relativePath).font(.caption).foregroundStyle(.secondary)
                    Text(snippet.markdown)
                        .font(.system(size: 11, design: .monospaced))
                        .textSelection(.enabled)
                        .padding(8)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .background(.background.secondary, in: .rect(cornerRadius: Radius.inset))
                }
            } else if !model.hasRepo {
                Button("Link Local Repo for Source…") {
                    if let url = ImportPanel.chooseFolder(message: "Choose the repository root for this app") { model.attachRepo(url) }
                }
                .controlSize(.small)
            }
        }
    }
}
