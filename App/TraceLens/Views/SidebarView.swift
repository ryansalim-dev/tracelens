import SwiftUI
import TraceLensCore

struct SidebarView: View {
    let model: WorkspaceModel
    @State private var expandedParents: Set<String> = []

    var body: some View {
        List(selection: listSelection) {
            Section("Workspace") {
                ForEach(WorkspaceSection.allCases) { section in
                    SectionRow(section: section, badge: badge(for: section))
                        .tag(section)
                        .disabled(!section.isAvailable || model.trace == nil)
                        .listRowBackground(snapshotSelectionBackground(for: section))
                }
            }
            Section("Results History") {
                ForEach(ResultsHistory.groups(from: model.results)) { group in
                    Text(group.title)
                        .font(Typography.sectionLabel)
                        .foregroundStyle(.secondary)
                        .lineLimit(1)
                        .padding(.top, Spacing.xs)
                    ForEach(group.entries) { entry in
                        if entry.children.isEmpty {
                            resultRow(entry.record, title: entry.record.label)
                        } else {
                            DisclosureGroup(isExpanded: expansion(for: entry.record.resultID)) {
                                ForEach(entry.children) { child in
                                    resultRow(child, title: ResultsHistory.childTitle(for: child))
                                }
                            } label: {
                                resultRow(entry.record, title: entry.record.label)
                            }
                        }
                    }
                }
                if model.results.isEmpty {
                    Text("Imported and recorded traces appear here.")
                        .font(Typography.callout)
                        .foregroundStyle(.secondary)
                }
            }
        }
        .listStyle(.sidebar)
        // Results refresh after the new Result opens, so watch both.
        .onChange(of: [model.openRecord?.resultID] + model.results.map(\.resultID), initial: true) {
            expandParent(of: model.openRecord?.resultID)
        }
    }

    private func resultRow(_ record: TraceResultRecord, title: String) -> some View {
        ResultRow(record: record, title: title, isOpen: record.resultID == model.openRecord?.resultID)
            .contentShape(Rectangle())
            .onTapGesture { Task { await model.open(resultID: record.resultID) } }
            .contextMenu { ResultContextMenu(model: model, record: record) }
    }

    private func expansion(for parentID: String) -> Binding<Bool> {
        Binding(get: { expandedParents.contains(parentID) },
                set: { if $0 { expandedParents.insert(parentID) } else { expandedParents.remove(parentID) } })
    }

    /// Opening a scoped Result (e.g. after re-scoping) reveals it under its whole-trace Result.
    private func expandParent(of resultID: String?) {
        guard let resultID else { return }
        for entry in ResultsHistory.groups(from: model.results).flatMap(\.entries)
        where entry.children.contains(where: { $0.resultID == resultID }) {
            expandedParents.insert(entry.record.resultID)
        }
    }

    /// `--snapshot` captures the system's selected-row highlight as a solid black bar (it is drawn with
    /// vibrancy that `cacheDisplay` can't render), so snapshot runs draw the selection themselves.
    private var listSelection: Binding<WorkspaceSection?> {
        #if DEBUG
        if DebugSnapshots.isActive { return .constant(nil) }
        #endif
        return sectionBinding
    }

    /// The snapshot-only selected-row background; nil (the system's own) outside snapshot runs.
    private func snapshotSelectionBackground(for section: WorkspaceSection) -> AnyView? {
        #if DEBUG
        if DebugSnapshots.isActive, model.trace != nil, section == model.section {
            return AnyView(RoundedRectangle(cornerRadius: Radius.inset)
                .fill(Color.secondary.opacity(0.2))
                .padding(.horizontal, Spacing.s))
        }
        #endif
        return nil
    }

    private var sectionBinding: Binding<WorkspaceSection?> {
        Binding(get: { model.section }, set: { if let s = $0, s.isAvailable { model.section = s } })
    }

    private func badge(for section: WorkspaceSection) -> Int? {
        guard let trace = model.trace else { return nil }
        switch section {
        case .findings: return trace.findings.count
        case .hangs: return trace.hangs.count + trace.hitches.count
        default: return nil
        }
    }
}

private struct SectionRow: View {
    let section: WorkspaceSection
    let badge: Int?

    var body: some View {
        if section.isAvailable {
            Label(section.title, systemImage: section.systemImage)
                .badge(badge ?? 0)
                .help(section.title)
        } else {
            Label(section.title, systemImage: section.systemImage)
                .comingSoon()
                .help("\(section.title) arrives in a later milestone")
        }
    }
}

private struct ResultRow: View {
    let record: TraceResultRecord
    let title: String
    let isOpen: Bool

    var body: some View {
        HStack(spacing: Spacing.s) {
            VerdictDot(level: record.healthLevel)
            VStack(alignment: .leading, spacing: Spacing.xxs) {
                Text(title)
                    .fontWeight(isOpen ? .semibold : .regular)
                    .lineLimit(1)
                Text(subtitle)
                    .font(Typography.caption)
                    .foregroundStyle(.secondary)
                    .lineLimit(1)
            }
        }
        .help("\(record.resultID): \(record.verdictSummary)")
    }

    /// "process · when"; the Flow is the group header above the row.
    private var subtitle: String {
        "\(record.processName ?? "–") · \(record.createdAt.formatted(.relative(presentation: .named)))"
    }
}

private struct ResultContextMenu: View {
    let model: WorkspaceModel
    let record: TraceResultRecord

    var body: some View {
        Button("Copy Result ID") { model.copy(record.resultID) }
        Button("Show Trace in Finder") {
            NSWorkspace.shared.activateFileViewerSelecting([URL(fileURLWithPath: record.tracePath)])
        }
        Divider()
        Button("Delete Result", role: .destructive) { Task { await model.delete(resultID: record.resultID) } }
    }
}

struct VerdictDot: View {
    let level: HealthLevel

    var body: some View {
        Circle()
            .fill(level.color)
            .frame(width: 9, height: 9)
            .accessibilityLabel(level.displayName)
    }
}
