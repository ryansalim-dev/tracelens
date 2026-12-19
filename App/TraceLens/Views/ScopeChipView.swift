import SwiftUI
import TraceLensCore

/// The toolbar's Scope chip: the open Result's Scope in one line. Clicking it opens `ScopePopover`;
/// × (shown only when a time window is set) re-analyzes the whole trace.
struct ScopeChipView: View {
    let model: WorkspaceModel
    let trace: AnalyzedTrace
    @State private var isPresented = false

    private var chip: ScopeChip { ScopeChip(scope: trace.scope, trace: trace) }

    var body: some View {
        HStack(spacing: Spacing.xs) {
            Button { isPresented.toggle() } label: {
                HStack(spacing: Spacing.xs) {
                    Image(systemName: "scope")
                    Text(chip.label).lineLimit(1)
                    Image(systemName: "chevron.down").font(Typography.caption).foregroundStyle(.secondary)
                }
            }
            .help("Scope: change the Run, Process or time window")
            .popover(isPresented: $isPresented, arrowEdge: .bottom) {
                ScopePopover(model: model, trace: trace)
            }
            if chip.hasTimeWindow {
                Button { Task { await model.resetToWholeTrace() } } label: {
                    Image(systemName: "xmark.circle.fill")
                }
                .help("Reset to the whole trace")
                .accessibilityLabel("Reset Scope to the whole trace")
            }
        }
        .disabled(model.isAnalyzing)
    }
}

/// Run, Process and time window for the open trace. Every change re-analyzes straight away
/// (a time field commits on Return, on leaving it, or when the popover closes); there is no Apply button.
struct ScopePopover: View {
    let model: WorkspaceModel
    let trace: AnalyzedTrace
    @State private var startText = ""
    @State private var endText = ""
    @FocusState private var focusedField: TimeField?

    private enum TimeField { case start, end }

    var body: some View {
        VStack(alignment: .leading, spacing: Spacing.m) {
            Text("SCOPE").font(Typography.sectionLabel).foregroundStyle(.secondary)
            Grid(alignment: .leading, horizontalSpacing: Spacing.m, verticalSpacing: Spacing.s) {
                GridRow {
                    Text("Run").gridColumnAlignment(.trailing)
                    Picker("Run", selection: runBinding) {
                        ForEach(trace.runs) { run in Text("\(run.number): \(run.name)").tag(run.number) }
                    }
                    .labelsHidden()
                }
                GridRow {
                    Text("Process")
                    Picker("Process", selection: processBinding) {
                        ForEach(trace.processes) { process in Text(process.title).tag(Optional(process.title)) }
                    }
                    .labelsHidden()
                }
                GridRow {
                    Text("Time")
                    HStack(spacing: Spacing.xs) {
                        TextField("0", text: $startText).frame(width: 72).focused($focusedField, equals: .start)
                        Text("–")
                        TextField("end", text: $endText).frame(width: 72).focused($focusedField, equals: .end)
                        Text("s").foregroundStyle(.secondary)
                    }
                    .textFieldStyle(.roundedBorder)
                    .onSubmit(applyTimeWindow)
                }
            }
            HStack {
                if model.isAnalyzing {
                    ProgressView().controlSize(.small)
                    Text(model.progressMessage).font(Typography.caption).foregroundStyle(.secondary).lineLimit(1)
                } else {
                    Text("Seconds from the start of the trace. Re-analyzes on Return or when you leave the field.")
                        .font(Typography.caption).foregroundStyle(.secondary)
                }
                Spacer(minLength: Spacing.s)
                if trace.scope.hasTimeWindow {
                    Button("Whole Trace") { Task { await model.resetToWholeTrace() } }
                }
            }
        }
        .disabled(model.isAnalyzing)
        .padding(Spacing.l)
        .frame(width: 380)
        .onAppear(perform: syncFields)
        .onChange(of: trace.scope) { syncFields() }
        // Tab or a click elsewhere commits the edit too; moving between the two fields waits for the second.
        .onChange(of: focusedField) { old, new in
            if old != nil, new == nil { applyTimeWindow() }
        }
        .onDisappear(perform: applyTimeWindow)
    }

    private var runBinding: Binding<Int> {
        Binding(get: { trace.scope.runNumber }, set: { run in
            var scope = trace.scope
            scope.runNumber = run
            Task { await model.apply(scope: scope) }
        })
    }

    private var processBinding: Binding<String?> {
        Binding(get: { trace.scope.processTitle }, set: { process in
            var scope = trace.scope
            scope.processTitle = process
            Task { await model.apply(scope: scope) }
        })
    }

    private func applyTimeWindow() {
        guard let scope = ScopeTimeWindowEdit.scope(start: startText, end: endText, applyingTo: trace.scope) else { return }
        Task { await model.apply(scope: scope) }
    }

    private func syncFields() {
        startText = ScopeTimeWindowEdit.fieldText(trace.scope.timeStartNs)
        endText = ScopeTimeWindowEdit.fieldText(trace.scope.timeEndNs)
    }
}
