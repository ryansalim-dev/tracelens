import SwiftUI
import TraceLensCore

struct HangsView: View {
    @Bindable var model: WorkspaceModel
    let trace: AnalyzedTrace

    var body: some View {
        if trace.hangs.isEmpty {
            ContentUnavailableView(
                trace.capabilities.hasHangs ? "No hangs in this scope" : "No Hangs track",
                systemImage: "hourglass",
                description: Text(trace.capabilities.hasHangs
                    ? "The main thread stayed responsive."
                    : "Record with the Hangs instrument to detect hangs. Animation Hitches need a physical device."))
        } else {
            VSplitView {
                Table(trace.hangs, selection: $model.selectedHangID) {
                    TableColumn("Start") { Text("\(Formatting.number(Double($0.startNs) / 1e9, decimals: 3))s").monospacedDigit() }
                        .width(70)
                    TableColumn("Duration") { Text(Formatting.ms($0.durationMs)).monospacedDigit() }
                        .width(70)
                    TableColumn("Type") { hang in
                        Text(hang.hangType).foregroundStyle(hang.severity.color)
                    }
                    .width(110)
                    TableColumn("Main Thread") { hang in
                        Text(kindText(hang)).foregroundStyle(.secondary)
                    }
                    .width(130)
                    TableColumn("Cause") { hang in
                        Text(hang.headline).lineLimit(1).truncationMode(.middle)
                    }
                }
                .frame(minHeight: 160)

                HangDetail(model: model, hang: selectedHang)
                    .frame(minHeight: 220)
            }
        }
    }

    private var selectedHang: HangIncident? {
        trace.hangs.first { $0.id == model.selectedHangID } ?? trace.hangs.first
    }

    private func kindText(_ hang: HangIncident) -> String {
        let cpu = hang.mainThreadCPUPercent.map { " · \(Int($0.rounded()))% CPU" } ?? ""
        return hang.kind.rawValue.capitalized + cpu
    }
}

private struct HangDetail: View {
    let model: WorkspaceModel
    let hang: HangIncident?

    var body: some View {
        ScrollView {
            if let hang {
                VStack(alignment: .leading, spacing: 10) {
                    HStack {
                        Text(hang.headline).font(.headline).textSelection(.enabled)
                        Spacer()
                        Button("Scope to This Hang") { Task { await model.scope(toHang: hang) } }
                            .controlSize(.small)
                            .buttonStyle(.glass)
                    }
                    if !hang.detectedCategories.isEmpty {
                        Text("Matched rules: " + hang.detectedCategories.joined(separator: ", "))
                            .font(.caption.monospaced())
                            .foregroundStyle(.secondary)
                    }
                    if !hang.blockingCalls.isEmpty {
                        VStack(alignment: .leading, spacing: 2) {
                            Text("Main-thread system calls").font(.caption.weight(.semibold)).foregroundStyle(.secondary)
                            ForEach(Array(hang.blockingCalls.enumerated()), id: \.offset) { _, call in
                                Text(verbatim: "\(call.name) — \(Formatting.ms(call.totalMs)) (\(call.count)×)")
                                    .font(.caption.monospaced())
                            }
                        }
                    }
                    if hang.heaviestStack.isEmpty {
                        Text(hang.kind == .busy
                             ? "No main-thread samples were captured for this hang."
                             : "The main thread was waiting, so the Time Profiler has no samples. Record with System Call Trace to see where it blocked.")
                            .font(.callout)
                            .foregroundStyle(.secondary)
                    } else {
                        Text(hang.kind == .busy ? "Heaviest main-thread stack" : "Where the main thread waited")
                            .font(.caption.weight(.semibold))
                            .foregroundStyle(.secondary)
                        StackListView(frames: hang.heaviestStack)
                    }
                }
                .padding(16)
                .frame(maxWidth: .infinity, alignment: .leading)
            }
        }
    }
}
