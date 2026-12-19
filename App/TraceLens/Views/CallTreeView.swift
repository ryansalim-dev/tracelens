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

    /// Children as the tree shows them, with runs of unsymbolicated siblings folded into one row.
    var displayRows: [CallTreeDisplayRow<TreeItem>] {
        CallTreePresentation.displayRows(for: children) { $0.node.tier == .unsymbolicated }
    }

    /// Id of the collapsed row for the run that starts at `startIndex` among this item's children.
    func runID(startIndex: Int) -> String { "\(id)#run\(startIndex)" }
}

/// One visible line of the flattened tree: a frame, or a collapsed run of unsymbolicated siblings.
struct TreeLine: Identifiable {
    enum Kind {
        case frame(TreeItem)
        case collapsed(CollapsedFrames<TreeItem>, parent: TreeItem)
    }

    let id: String
    let kind: Kind
    let isExpanded: Bool

    var item: TreeItem? {
        if case .frame(let item) = kind { item } else { nil }
    }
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
        VStack(spacing: 0) {
            CaveatChipBar(model: model, trace: trace)
            split
        }
    }

    private var split: some View {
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
                .padding(.horizontal, Spacing.m)
                .padding(.vertical, Spacing.s)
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
            selectedNode = id.flatMap { id in lines.first { $0.id == id } }?.item?.node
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
                switch line.kind {
                case .frame(let item):
                    CallTreeRowView(item: item, isExpanded: line.isExpanded) { toggle(line.id) }
                        .contextMenu { FrameContextMenu(model: model, node: item.node) }
                case .collapsed(let run, let parent):
                    CollapsedFramesRowView(run: run, depth: parent.depth + 1, isExpanded: line.isExpanded) { toggle(line.id) }
                }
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
        expanded = Self.openingExpansion(of: built)
        selection = nil
        relayout()
    }

    /// The heaviest path, plus every collapsed run it passes through, so the path stays visible on open.
    private static func openingExpansion(of root: TreeItem) -> Set<String> {
        let path = root.heaviestPathIDs()
        var ids = path
        var current: TreeItem? = root
        while let item = current, path.contains(item.id) {
            for case .collapsed(let run) in item.displayRows where run.frames.contains(where: { path.contains($0.id) }) {
                ids.insert(item.runID(startIndex: run.startIndex))
            }
            current = item.children.first
        }
        return ids
    }

    private func toggle(_ id: String) {
        if expanded.contains(id) { expanded.remove(id) } else { expanded.insert(id) }
        relayout()
    }

    private func setSelected(expanded value: Bool) -> KeyPress.Result {
        guard let id = selection, let line = lines.first(where: { $0.id == id }) else { return .ignored }
        if let item = line.item, item.children.isEmpty { return .ignored }
        if value { expanded.insert(id) } else { expanded.remove(id) }
        relayout()
        return .handled
    }

    private func relayout() {
        guard let root else { lines = []; return }
        var result: [TreeLine] = []
        var stack: [TreeLine.Kind] = [.frame(root)]
        while let kind = stack.popLast() {
            switch kind {
            case .frame(let item):
                let open = expanded.contains(item.id)
                result.append(TreeLine(id: item.id, kind: kind, isExpanded: open))
                guard open else { continue }
                let children: [TreeLine.Kind] = item.displayRows.map { row in
                    switch row {
                    case .frame(let child): .frame(child)
                    case .collapsed(let run): .collapsed(run, parent: item)
                    }
                }
                stack.append(contentsOf: children.reversed())
            case .collapsed(let run, let parent):
                let id = parent.runID(startIndex: run.startIndex)
                let open = expanded.contains(id)
                result.append(TreeLine(id: id, kind: kind, isExpanded: open))
                if open { stack.append(contentsOf: run.frames.reversed().map { .frame($0) }) }
            }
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

/// Column widths of the dense table, shared by frame and collapsed rows so they line up.
private enum CallTreeColumns {
    static let total: CGFloat = 64
    static let percent: CGFloat = 44
    static let selfTime: CGFloat = 56
    static let indent: CGFloat = 12
    static let disclosure: CGFloat = 12
}

/// The time, percent and self-time columns at the start of every row.
private struct TimeColumns: View {
    let totalMs: Double
    let percent: Double
    let selfMs: Double

    var body: some View {
        Text(Formatting.ms(totalMs))
            .font(Typography.codeCaption)
            .frame(width: CallTreeColumns.total, alignment: .trailing)
        Text(Formatting.percent(percent))
            .font(Typography.codeCaption)
            .foregroundStyle(.secondary)
            .frame(width: CallTreeColumns.percent, alignment: .trailing)
        Text(selfMs > 0 ? Formatting.ms(selfMs) : "")
            .font(Typography.codeCaption)
            .foregroundStyle(.tertiary)
            .frame(width: CallTreeColumns.selfTime, alignment: .trailing)
    }
}

private struct DisclosureButton: View {
    let isExpanded: Bool
    let depth: Int
    let toggle: () -> Void

    var body: some View {
        Button(action: toggle) {
            Image(systemName: "chevron.right")
                .rotationEffect(.degrees(isExpanded ? 90 : 0))
                .font(Typography.footnote.weight(.semibold))
                .frame(width: CallTreeColumns.disclosure)
        }
        .buttonStyle(.plain)
        .padding(.leading, CGFloat(min(depth, 40)) * CallTreeColumns.indent)
    }
}

private struct CallTreeRowView: View {
    let item: TreeItem
    let isExpanded: Bool
    let toggle: () -> Void

    private var node: CallTreeNode { item.node }

    var body: some View {
        HStack(spacing: Spacing.s) {
            TimeColumns(totalMs: node.totalTimeMs, percent: node.totalPercent, selfMs: node.selfTimeMs)
            DisclosureButton(isExpanded: isExpanded, depth: item.depth, toggle: toggle)
                .opacity(item.children.isEmpty ? 0 : 1)
            TierBadge(tier: node.tier)
                .opacity(node.moduleName.isEmpty ? 0 : 1)
            Text(node.symbolName)
                .font(Typography.code)
                .fontWeight(node.tier == .app ? .semibold : .regular)
                .foregroundStyle(node.tier == .system || node.tier == .unsymbolicated ? .secondary : .primary)
                .lineLimit(1)
                .truncationMode(.middle)
            if !node.moduleName.isEmpty {
                Text(node.moduleName)
                    .font(Typography.caption)
                    .foregroundStyle(.tertiary)
                    .lineLimit(1)
            }
        }
    }
}

/// "N unsymbolicated frames": a run of unsymbolicated siblings folded into one row; expands to show them.
private struct CollapsedFramesRowView: View {
    let run: CollapsedFrames<TreeItem>
    let depth: Int
    let isExpanded: Bool
    let toggle: () -> Void

    var body: some View {
        let nodes = run.map(\.node)
        HStack(spacing: Spacing.s) {
            TimeColumns(totalMs: nodes.totalTimeMs, percent: nodes.totalPercent, selfMs: 0)
            DisclosureButton(isExpanded: isExpanded, depth: depth, toggle: toggle)
            TierBadge(tier: .unsymbolicated)
            Text("\(run.count) unsymbolicated frames")
                .font(Typography.callout)
                .italic()
                .foregroundStyle(.secondary)
                .lineLimit(1)
            if let module = nodes.moduleName {
                Text(module)
                    .font(Typography.caption)
                    .foregroundStyle(.tertiary)
                    .lineLimit(1)
            }
        }
        .contentShape(.rect)
        .onTapGesture(count: 2, perform: toggle)
        .help(isExpanded ? "Collapse these frames" : "Show the \(run.count) hidden frames")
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
                HStack(spacing: Spacing.s) {
                    TierBadge(tier: h.tier)
                    Text(h.symbolName).font(Typography.code).lineLimit(1).truncationMode(.middle)
                }
            }
            TableColumn("Called From (App)") { h in
                Text(h.topAppCaller.map { Formatting.shortSymbol($0.symbolName) } ?? "")
                    .font(Typography.codeCaption).foregroundStyle(.secondary).lineLimit(1)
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
                VStack(alignment: .leading, spacing: Spacing.m) {
                    HStack(alignment: .firstTextBaseline, spacing: Spacing.s) {
                        TierBadge(tier: node.tier)
                        Text(node.symbolName)
                            .font(Typography.code.weight(.semibold))
                            .textSelection(.enabled)
                    }
                    Grid(alignment: .leading, horizontalSpacing: Spacing.m, verticalSpacing: Spacing.xs) {
                        GridRow { Text("Tier").foregroundStyle(.secondary); Text(node.tier.displayName).foregroundStyle(node.tier.color) }
                        GridRow { Text("Module").foregroundStyle(.secondary); Text(node.moduleName.isEmpty ? "–" : node.moduleName) }
                        GridRow { Text("Total").foregroundStyle(.secondary); Text("\(Formatting.ms(node.totalTimeMs)) (\(Formatting.percent(node.totalPercent)))").monospacedDigit() }
                        GridRow { Text("Self").foregroundStyle(.secondary); Text(Formatting.ms(node.selfTimeMs)).monospacedDigit() }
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
                    .font(Typography.callout)
                    let terms = SymbolNormalizer.searchTerms(for: node.symbolName)
                    if !terms.isEmpty {
                        Text("Search: " + terms.joined(separator: ", "))
                            .font(Typography.codeCaption)
                            .foregroundStyle(.secondary)
                            .textSelection(.enabled)
                    }
                    SourceContext(model: model, location: node.sourceLocation)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .cardSurface(padding: Spacing.l)
                .padding(Spacing.m)
            } else {
                Text("Select a frame to inspect it.")
                    .font(Typography.callout)
                    .foregroundStyle(.secondary)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .cardSurface(padding: Spacing.l)
                    .padding(Spacing.m)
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
                VStack(alignment: .leading, spacing: Spacing.xs) {
                    Text(snippet.relativePath).font(Typography.caption).foregroundStyle(.secondary)
                    Text(snippet.markdown)
                        .font(Typography.codeCaption)
                        .textSelection(.enabled)
                        .padding(Spacing.s)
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
