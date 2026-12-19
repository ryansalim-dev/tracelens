import SwiftUI
import TraceLensCore

/// Run, process and time-window controls. Changes apply on "Apply" (or Return in a time field).
struct ScopeBar: View {
    @Bindable var model: WorkspaceModel
    let trace: AnalyzedTrace

    var body: some View {
        HStack(spacing: 14) {
            Picker("Run", selection: $model.scopeRun) {
                ForEach(trace.runs) { run in
                    Text("\(run.number): \(run.name)").tag(run.number)
                }
            }
            .fixedSize()

            Picker("Process", selection: $model.scopeProcess) {
                ForEach(trace.processes) { process in
                    Text(process.title).tag(Optional(process.title))
                }
            }
            .frame(maxWidth: 260)

            HStack(spacing: 6) {
                Text("Time")
                TextField("start", text: $model.scopeStartSeconds)
                    .frame(width: 70)
                    .onSubmit { Task { await model.applyScope() } }
                Text("–")
                TextField("end", text: $model.scopeEndSeconds)
                    .frame(width: 70)
                    .onSubmit { Task { await model.applyScope() } }
                Text("s").foregroundStyle(.secondary)
            }
            .textFieldStyle(.roundedBorder)

            Button("Apply") { Task { await model.applyScope() } }
                .disabled(model.isAnalyzing || !isDirty)
            if trace.scope.hasTimeWindow {
                Button("Whole Trace") { Task { await model.resetScope() } }
                    .disabled(model.isAnalyzing)
            }
            Spacer()
            Text(trace.capabilities.analyzedPillars.map(\.displayName).joined(separator: " · "))
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .controlSize(.small)
        .padding(.horizontal, 16)
        .padding(.vertical, 8)
    }

    private var isDirty: Bool {
        model.scopeRun != trace.scope.runNumber
            || model.scopeProcess != trace.scope.processTitle
            || WorkspaceModel.nanoseconds(model.scopeStartSeconds) != trace.scope.timeStartNs
            || WorkspaceModel.nanoseconds(model.scopeEndSeconds) != trace.scope.timeEndNs
    }
}
