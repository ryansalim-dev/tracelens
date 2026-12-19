import SwiftUI
import TraceLensCore
import UniformTypeIdentifiers

struct ContentView: View {
    let model: WorkspaceModel
    @State private var isDropTargeted = false

    var body: some View {
        workspace
        .toolbar { WorkspaceToolbar(model: model) }
        .navigationTitle(model.trace?.label ?? "TraceLens")
        .navigationSubtitle(model.trace.map { subtitle(for: $0) } ?? "")
        .onDrop(of: [.fileURL], isTargeted: $isDropTargeted) { providers in
            handleDrop(providers)
        }
        .overlay {
            if isDropTargeted {
                RoundedRectangle(cornerRadius: Radius.panel)
                    .strokeBorder(.tint, style: StrokeStyle(lineWidth: 3, dash: [10, 6]))
                    .padding(8)
                    .allowsHitTesting(false)
            }
        }
        .overlay(alignment: .bottom) {
            if let toast = model.toast {
                Text(toast)
                    .padding(.horizontal, 16)
                    .padding(.vertical, 8)
                    .glassEffect(in: .capsule)
                    .padding(.bottom, 20)
                    .transition(.move(edge: .bottom).combined(with: .opacity))
            }
        }
        .animation(.snappy, value: model.toast)
        .alert("TraceLens", isPresented: errorBinding) {
            Button("OK") { model.errorMessage = nil }
        } message: {
            Text(model.errorMessage ?? "")
        }
    }

    @ViewBuilder private var workspace: some View {
        #if DEBUG
        if DebugSnapshots.isActive {
            // `--snapshot` can't capture the glass sidebar column, so snapshots show the same sidebar inline.
            HStack(spacing: 0) {
                SidebarView(model: model)
                    .frame(width: 250)
                Divider()
                DetailView(model: model)
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
            }
        } else {
            splitView
        }
        #else
        splitView
        #endif
    }

    private var splitView: some View {
        NavigationSplitView {
            SidebarView(model: model)
                .navigationSplitViewColumnWidth(min: 220, ideal: 250, max: 320)
        } detail: {
            DetailView(model: model)
        }
    }

    private var errorBinding: Binding<Bool> {
        Binding(get: { model.errorMessage != nil }, set: { if !$0 { model.errorMessage = nil } })
    }

    private func subtitle(for trace: AnalyzedTrace) -> String {
        let process = trace.scope.processTitle.map { ProcessTrack(title: $0).name } ?? ""
        return "\(process) · \(Formatting.number(trace.metrics.durationSeconds))s"
    }

    private func handleDrop(_ providers: [NSItemProvider]) -> Bool {
        guard let provider = providers.first else { return false }
        _ = provider.loadObject(ofClass: URL.self) { url, _ in
            guard let url, url.pathExtension == "trace" else { return }
            Task { @MainActor in await model.importTrace(url) }
        }
        return true
    }
}

/// The main window's toolbar, on Liquid Glass: Record and Import on the leading edge, the Scope chip and
/// analysis progress in the centre, Copy for AI and Settings on the trailing edge.
struct WorkspaceToolbar: ToolbarContent {
    let model: WorkspaceModel

    var body: some ToolbarContent {
        // One glass group for starting a trace: record a new one or import one.
        ToolbarItemGroup(placement: .navigation) {
            RecordButton(recorder: model.recorder)
            Button {
                ImportPanel.present(model: model)
            } label: {
                Label("Import .trace", systemImage: "square.and.arrow.down")
            }
            .help("Import an Instruments .trace file (⌘O)")
        }

        // Scope chip (#22), then analysis progress, share the centre. Each is added only when it has content,
        // because an empty toolbar item still draws a separator.
        if let trace = model.trace {
            ToolbarItem(placement: .principal) {
                ScopeChipView(model: model, trace: trace)
            }
        }

        if model.isAnalyzing {
            ToolbarItem(placement: .principal) {
                HStack(spacing: Spacing.s) {
                    ProgressView().controlSize(.small)
                    Text(model.progressMessage).font(Typography.callout).foregroundStyle(.secondary).lineLimit(1)
                }
                .frame(minWidth: 260)
            }
        }

        ToolbarItem(placement: .primaryAction) {
            Menu {
                ForEach(ExportOptions.Detail.allCases, id: \.self) { detail in
                    Button("Copy \(detail.rawValue.capitalized) Report (~\(detail.tokenBudget / 1000)k tokens)") {
                        model.copyAIBundle(detail: detail)
                    }
                }
                Divider()
                Button("Save Markdown Report…") { model.saveExport(markdown: true) }
                Button("Save trace-digest.json…") { model.saveExport(markdown: false) }
            } label: {
                Label("Copy for AI", systemImage: "sparkles")
                    .labelStyle(.titleAndIcon)
            } primaryAction: {
                model.copyAIBundle(detail: model.settings.export.detail)
            }
            .disabled(model.trace == nil)
            .help("Copy a token-budgeted report for a coding agent")
        }

        ToolbarSpacer(.fixed, placement: .primaryAction)

        ToolbarItem(placement: .primaryAction) {
            SettingsLink {
                Label("Settings", systemImage: "gearshape")
            }
            .help("Settings (⌘,)")
        }
    }
}

struct DetailView: View {
    let model: WorkspaceModel

    var body: some View {
        if let trace = model.trace {
            VStack(spacing: 0) {
                switch model.section {
                case .findings: FindingsView(model: model, trace: trace)
                case .callTree: CallTreeView(model: model, trace: trace)
                case .hangs: HangsView(model: model, trace: trace)
                case .swiftUI, .concurrency, .compare: ComingLaterView(section: model.section)
                }
            }
        } else if model.isAnalyzing {
            ProgressView(model.progressMessage)
                .frame(maxWidth: .infinity, maxHeight: .infinity)
        } else {
            EmptyStateView(model: model)
        }
    }
}

struct EmptyStateView: View {
    let model: WorkspaceModel

    var body: some View {
        ContentUnavailableView {
            Label("Drop a .trace here", systemImage: "waveform.path.ecg.rectangle")
        } description: {
            Text("TraceLens analyzes Instruments traces locally: Time Profiler and Hangs today, with SwiftUI and Swift Concurrency next. Nothing leaves your Mac.")
        } actions: {
            Button("Import .trace…") { ImportPanel.present(model: model) }
                .buttonStyle(.glassProminent)
        }
    }
}

struct ComingLaterView: View {
    let section: WorkspaceSection

    var body: some View {
        ContentUnavailableView(section.title, systemImage: section.systemImage,
                               description: Text("This view arrives in a later milestone."))
    }
}
