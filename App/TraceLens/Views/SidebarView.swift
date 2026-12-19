import SwiftUI
import TraceLensCore

struct SidebarView: View {
    let model: WorkspaceModel

    var body: some View {
        List(selection: sectionBinding) {
            Section("Workspace") {
                ForEach(WorkspaceSection.allCases) { section in
                    SectionRow(section: section, badge: badge(for: section))
                        .tag(section)
                        .disabled(!section.isAvailable || model.trace == nil)
                }
            }
            Section("Results History") {
                ForEach(model.results) { record in
                    ResultRow(record: record, isOpen: record.resultID == model.openRecord?.resultID)
                        .contentShape(Rectangle())
                        .onTapGesture { Task { await model.open(resultID: record.resultID) } }
                        .contextMenu { ResultContextMenu(model: model, record: record) }
                }
                if model.results.isEmpty {
                    Text("Imported and recorded traces appear here.")
                        .font(.callout)
                        .foregroundStyle(.secondary)
                }
            }
        }
        .listStyle(.sidebar)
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
        Label(section.title, systemImage: section.systemImage)
            .badge(badge ?? 0)
            .help(section.isAvailable ? section.title : "\(section.title) arrives in a later milestone")
    }
}

private struct ResultRow: View {
    let record: TraceResultRecord
    let isOpen: Bool

    var body: some View {
        HStack(spacing: 8) {
            VerdictDot(level: record.healthLevel)
            VStack(alignment: .leading, spacing: 2) {
                Text(record.label)
                    .fontWeight(isOpen ? .semibold : .regular)
                    .lineLimit(1)
                Text(subtitle)
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .lineLimit(1)
            }
        }
        .help("\(record.resultID): \(record.verdictSummary)")
    }

    /// "Flow: checkout · process · when"; Results without a Flow (imported or unnamed) leave it out.
    private var subtitle: String {
        let flow = record.flowLabel.map { "Flow: \($0)" }
        return [flow, record.processName ?? "–", record.createdAt.formatted(.relative(presentation: .named))]
            .compactMap { $0 }.joined(separator: " · ")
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

extension HealthLevel {
    var color: Color {
        switch self {
        case .healthy: .green
        case .needsAttention: .orange
        case .critical: .red
        }
    }
}

extension IncidentSeverity {
    var color: Color {
        switch self {
        case .info: .secondary
        case .warning: .yellow
        case .severe: .orange
        case .critical: .red
        }
    }
}

extension FrameTier {
    var color: Color {
        switch self {
        case .app: .blue
        case .thirdParty: .purple
        case .system: .secondary
        case .unsymbolicated: .gray
        }
    }
}
