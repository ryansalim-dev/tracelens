import SwiftUI
import TraceLensCore

/// Hangs list/detail, laid out like the Findings split: a compact list on the left, the selected Hang on the right.
struct HangsView: View {
    let model: WorkspaceModel
    let trace: AnalyzedTrace

    var body: some View {
        Group {
            switch HangsPresentation.content(for: trace) {
            case .noHangsTrack:
                HangsEmptyView(title: "No Hangs track",
                               message: "Record with the Hangs instrument to detect hangs. Animation Hitches need a physical device.")
            case .noHangs:
                HangsEmptyView(title: "No hangs in this Scope", message: "The main thread stayed responsive.")
            case .rows(let rows):
                HangsSplit(model: model, trace: trace, rows: rows)
            }
        }
        .background(Color(nsColor: .windowBackgroundColor))
    }
}

private struct HangsSplit: View {
    let model: WorkspaceModel
    let trace: AnalyzedTrace
    let rows: [HangRow]
    @FocusState private var listFocused: Bool

    var body: some View {
        HStack(spacing: 0) {
            List(rows, selection: selection) { row in
                HangRowView(row: row).tag(row.id)
            }
            .listStyle(.inset)
            .scrollContentBackground(.hidden)
            .focused($listFocused)
            .frame(width: 400)
            Divider()
            ScrollView {
                Group {
                    if let hang = trace.hangs.first(where: { $0.id == selectedID }) {
                        HangDetail(model: model, hang: hang)
                    } else if let hitch = trace.hitches.first(where: { $0.id == selectedID }) {
                        HitchDetail(hitch: hitch)
                    }
                }
                .padding(Spacing.xl)
                .frame(maxWidth: 820, alignment: .leading)
                .frame(maxWidth: .infinity, alignment: .leading)
            }
        }
        .onAppear { listFocused = true }
    }

    private var selectedID: String? { HangsPresentation.selection(model.selectedHangID, in: rows) }

    private var selection: Binding<String?> {
        Binding(get: { selectedID }, set: { if let id = $0 { model.selectedHangID = id } })
    }
}

private struct HangRowView: View {
    let row: HangRow

    var body: some View {
        HStack(spacing: Spacing.s + 2) {
            RoundedRectangle(cornerRadius: 2)
                .fill(row.severity.color)
                .frame(width: 4, height: 30)
            VStack(alignment: .leading, spacing: Spacing.xxs) {
                HStack(spacing: Spacing.s) {
                    Text(row.type).font(Typography.body.weight(.medium)).foregroundStyle(row.severity.color)
                    Text(row.duration).font(Typography.body.weight(.medium).monospacedDigit())
                    Spacer(minLength: Spacing.s)
                    Text("at \(row.start)").font(Typography.caption.monospacedDigit()).foregroundStyle(.secondary)
                }
                HStack(spacing: Spacing.xs) {
                    Text(row.mainThread).foregroundStyle(.secondary)
                    Text("·").foregroundStyle(.tertiary)
                    Text(row.cause).lineLimit(1).truncationMode(.middle)
                }
                .font(Typography.caption)
            }
        }
        .padding(.vertical, Spacing.xs)
        .help(row.cause)
    }
}

private struct HangDetail: View {
    let model: WorkspaceModel
    let hang: HangIncident

    var body: some View {
        VStack(alignment: .leading, spacing: Spacing.m + 2) {
            IncidentHeader(severity: hang.severity, type: hang.hangType, id: hang.id)
            Text(hang.headline)
                .font(Typography.title)
                .textSelection(.enabled)
                .fixedSize(horizontal: false, vertical: true)
            Text(summary)
                .font(Typography.callout.monospacedDigit())
                .foregroundStyle(.secondary)
            Button {
                Task { await model.scope(toHang: hang) }
            } label: {
                Label("Scope to This Hang", systemImage: "scope")
            }
            .buttonStyle(.primaryAction)
            .help("Re-analyze only the window around this Hang")
            .padding(.vertical, Spacing.xs)

            if !hang.detectedCategories.isEmpty {
                DetailBlock(title: "Matched rules") {
                    Text(hang.detectedCategories.joined(separator: ", "))
                        .font(Typography.codeCaption)
                        .textSelection(.enabled)
                }
            }
            if !hang.blockingCalls.isEmpty {
                DetailBlock(title: "Main-thread system calls") {
                    SystemCallsList(calls: hang.blockingCalls)
                }
            }
            if hang.heaviestStack.isEmpty {
                DetailBlock(title: "Stack") {
                    Text(hang.kind == .busy
                         ? "No main-thread samples were captured for this hang."
                         : "The main thread was waiting, so the Time Profiler has no samples. Record with System Call Trace to see where it blocked.")
                        .font(Typography.callout)
                        .foregroundStyle(.secondary)
                        .fixedSize(horizontal: false, vertical: true)
                }
            } else {
                DetailBlock(title: hang.kind == .busy ? "Heaviest main-thread stack" : "Where the main thread waited") {
                    StackListView(frames: hang.heaviestStack)
                }
            }
        }
    }

    private var summary: String {
        let start = Formatting.number(Double(hang.startNs) / 1e9, decimals: 3)
        let cpu = hang.mainThreadCPUPercent.map { " · \(Int($0.rounded()))% CPU" } ?? ""
        return "\(Formatting.ms(hang.durationMs)) at \(start)s · main thread \(hang.kind.rawValue)\(cpu)"
    }
}

private struct HitchDetail: View {
    let hitch: HitchIncident

    var body: some View {
        VStack(alignment: .leading, spacing: Spacing.m + 2) {
            IncidentHeader(severity: hitch.severity, type: "Hitch", id: hitch.id)
            Text(hitch.headline).font(Typography.title).textSelection(.enabled)
            Text("\(Formatting.ms(hitch.durationMs)) at \(Formatting.number(Double(hitch.startNs) / 1e9, decimals: 3))s")
                .font(Typography.callout.monospacedDigit())
                .foregroundStyle(.secondary)
            if !hitch.detectedCategories.isEmpty {
                DetailBlock(title: "Matched rules") {
                    Text(hitch.detectedCategories.joined(separator: ", ")).font(Typography.codeCaption)
                }
            }
            if !hitch.heaviestStack.isEmpty {
                DetailBlock(title: "Heaviest stack") { StackListView(frames: hitch.heaviestStack) }
            }
        }
    }
}

private struct IncidentHeader: View {
    let severity: IncidentSeverity
    let type: String
    let id: String

    var body: some View {
        HStack(spacing: Spacing.s) {
            SeverityPill(severity: severity)
            Text(type).font(Typography.caption).foregroundStyle(.secondary)
            Spacer(minLength: Spacing.s)
            Text(id).font(Typography.codeCaption).foregroundStyle(.tertiary).textSelection(.enabled)
        }
    }
}

private struct DetailBlock<Content: View>: View {
    let title: String
    @ViewBuilder let content: Content

    var body: some View {
        VStack(alignment: .leading, spacing: Spacing.s) {
            Text(title).font(Typography.sectionLabel).foregroundStyle(.secondary)
            content
        }
    }
}

private struct SystemCallsList: View {
    let calls: [BlockingCall]

    var body: some View {
        Grid(alignment: .leading, horizontalSpacing: Spacing.m, verticalSpacing: Spacing.xs) {
            ForEach(Array(calls.enumerated()), id: \.offset) { _, call in
                GridRow {
                    Text(call.name).font(Typography.codeCaption).lineLimit(1).truncationMode(.middle).textSelection(.enabled)
                    Text(Formatting.ms(call.totalMs)).font(Typography.codeCaption).gridColumnAlignment(.trailing)
                    Text(verbatim: "\(call.count)×").font(Typography.codeCaption).foregroundStyle(.secondary)
                        .gridColumnAlignment(.trailing)
                }
            }
        }
        .padding(10)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(.background.tertiary, in: .rect(cornerRadius: Radius.inset))
    }
}

private struct HangsEmptyView: View {
    let title: String
    let message: String

    var body: some View {
        VStack {
            ContentUnavailableView(title, systemImage: "hourglass", description: Text(message))
                .frame(maxWidth: 460)
                .cardSurface(padding: Spacing.xl)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .padding(Spacing.xl)
    }
}
