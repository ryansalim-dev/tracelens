import SwiftUI
import TraceLensCore

/// Toolbar control: "● Record (HitchyCart · iPhone 17 Pro) ▾" when idle, a live timer and Stop button while
/// recording. It sits on the toolbar's Liquid Glass; the popover's content sits on solid cards.
struct RecordButton: View {
    let recorder: RecordingModel
    @State private var showsPopover = false

    var body: some View {
        Group {
            switch recorder.phase {
            case .idle:
                Button { showsPopover = true } label: {
                    HStack(spacing: Spacing.xsm) {
                        Image(systemName: "record.circle.fill")
                            .symbolRenderingMode(.palette)
                            .foregroundStyle(.white, SeverityTone.critical.color)
                        Text("Record")
                        if let target = recorder.selectedTarget {
                            Text(target.summary).foregroundStyle(.secondary).lineLimit(1)
                        }
                        Image(systemName: "chevron.down").font(Typography.footnote.weight(.semibold)).foregroundStyle(.secondary)
                    }
                }
                .help("Record a new trace")
            case .starting(let step):
                ToolbarProgress(text: step)
            case .recording(let recording):
                LiveRecordingButton(recording: recording) { Task { await recorder.stop() } }
            case .stopping:
                ToolbarProgress(text: "Finalizing trace…")
            }
        }
        .popover(isPresented: $showsPopover, arrowEdge: .bottom) {
            RecordPopover(recorder: recorder) { showsPopover = false }
        }
        .alert("Recording", isPresented: errorBinding) {
            Button("OK") { recorder.errorMessage = nil }
        } message: {
            Text(recorder.errorMessage ?? "")
        }
    }

    private var errorBinding: Binding<Bool> {
        Binding(get: { recorder.errorMessage != nil }, set: { if !$0 { recorder.errorMessage = nil } })
    }
}

/// A spinner and a short step, shown in the toolbar while a recording starts or finalizes.
private struct ToolbarProgress: View {
    let text: String

    var body: some View {
        HStack(spacing: Spacing.xsm) {
            ProgressView().controlSize(.small)
            Text(text).lineLimit(1)
        }
        .padding(.horizontal, Spacing.s)
    }
}

/// The toolbar control while recording: a pulsing dot, the elapsed time, the Flow label and Stop.
/// A red glass capsule so a running recording is never missed. Recordings started by
/// `tracelens record` carry a CLI badge, so the person knows an agent is waiting on them.
struct LiveRecordingButton: View {
    let recording: ActiveRecording
    let stop: () -> Void

    var body: some View {
        Button(action: stop) {
            HStack(spacing: Spacing.xsm) {
                Image(systemName: "circle.fill")
                    .font(Typography.indicatorIcon)
                    .symbolEffect(.pulse, options: .repeating)
                TimelineView(.periodic(from: recording.startedAt, by: 1)) { context in
                    Text(RecordingClock.elapsed(from: recording.startedAt, to: context.date))
                        .monospacedDigit()
                        .fontWeight(.semibold)
                }
                Text(recording.displayLabel).lineLimit(1).opacity(0.85)
                if recording.startedFromCLI {
                    Text("CLI")
                        .font(Typography.badge)
                        .padding(.horizontal, Spacing.xs)
                        .padding(.vertical, Spacing.xxs)
                        .overlay(Capsule().strokeBorder(.white.opacity(0.7), lineWidth: 1))
                }
                Label("Stop", systemImage: "stop.fill")
                    .fontWeight(.semibold)
            }
        }
        .buttonStyle(.glassProminent)
        .tint(SeverityTone.critical.color)
        .help((recording.startedFromCLI ? "Started by `tracelens record`; the agent gets the Result from `tracelens stop`. " : "")
              + "Stop on \(recording.destinationName) and analyze. Instruments: \(recording.instruments.joined(separator: ", "))")
    }
}

/// "New Recording": choose a Target, Flow label, Pillars preset and time limit, then start.
struct RecordPopover: View {
    @Bindable var recorder: RecordingModel
    let dismiss: () -> Void
    /// Off in `--snapshot` runs, which show synthetic Targets instead of this Mac's.
    var discoversOnAppear = true

    var body: some View {
        VStack(alignment: .leading, spacing: Spacing.l) {
            header

            if recorder.isDiscovering && recorder.discovery.targets.isEmpty {
                HStack(spacing: Spacing.s) {
                    ProgressView().controlSize(.small)
                    Text("Looking for simulators, devices and builds…")
                }
                .font(Typography.callout)
                .foregroundStyle(.secondary)
                .frame(maxWidth: .infinity, alignment: .leading)
                .cardSurface(padding: Spacing.m)
            } else if recorder.discovery.targets.isEmpty {
                EmptyTargetsCard(hint: EmptyTargetsHint(discovery: recorder.discovery))
            } else {
                sessionCard
                if let target = recorder.selectedTarget {
                    TargetDetailsCard(card: TargetCard(target: target, preset: recorder.preset))
                }
            }

            ForEach(recorder.discovery.warnings, id: \.self) { warning in
                Label(warning, systemImage: "exclamationmark.triangle")
                    .font(Typography.caption)
                    .foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
            }

            HStack(spacing: Spacing.s) {
                Spacer()
                Button("Cancel", action: dismiss)
                    .keyboardShortcut(.cancelAction)
                Button {
                    dismiss()
                    Task { await recorder.start() }
                } label: {
                    Label("Start Recording", systemImage: "record.circle")
                        .fontWeight(.semibold)
                }
                .buttonStyle(.primaryAction(tint: SeverityTone.critical.color))
                .keyboardShortcut(.defaultAction)
                .disabled(recorder.selectedTarget?.destination.isReady != true)
            }
            .controlSize(.large)
        }
        .padding(Spacing.l + Spacing.xs)
        .frame(width: 460)
        .task { if discoversOnAppear { await recorder.refreshTargets() } }
    }

    private var header: some View {
        HStack(spacing: Spacing.m) {
            Image(systemName: "record.circle.fill")
                .font(Typography.largeTileIcon)
                .foregroundStyle(SeverityTone.critical.color)
                .frame(width: 36, height: 36)
                .background(SeverityTone.critical.color.pillFill, in: .rect(cornerRadius: Radius.inset))
            VStack(alignment: .leading, spacing: Spacing.xxs) {
                Text("New Recording").font(Typography.title)
                Text("Record a flow on a simulator or device while you drive the app.")
                    .font(Typography.caption)
                    .foregroundStyle(.secondary)
            }
            Spacer(minLength: Spacing.s)
            Button {
                Task { await recorder.refreshTargets() }
            } label: {
                Label("Refresh Targets", systemImage: "arrow.clockwise")
            }
            .labelStyle(.iconOnly)
            .buttonStyle(.borderless)
            .disabled(recorder.isDiscovering)
            .help("Look for simulators, devices and builds again")
        }
    }

    private var sessionCard: some View {
        SettingsCard(title: "Session", systemImage: "slider.horizontal.3") {
            SettingsRow(title: "Target") {
                Picker("Target", selection: $recorder.selectedTargetID) {
                    ForEach(recorder.discovery.targets) { target in
                        Text(TargetCard(target: target, preset: recorder.preset).pickerLabel).tag(Optional(target.buildID))
                    }
                }
                .labelsHidden()
                .fixedSize()
            }
            SettingsRow(title: "Flow label") {
                TextField("Flow label", text: $recorder.label, prompt: Text("e.g. Checkout Flow"))
                    .labelsHidden()
                    .textFieldStyle(.roundedBorder)
                    .frame(width: 220)
            }
            SettingsRow(title: "Pillars") {
                Picker("Pillars", selection: $recorder.preset) {
                    ForEach(RecordingPreset.allCases) { Text($0.displayName).tag($0) }
                }
                .labelsHidden()
                .fixedSize()
            }
            SettingsRow(title: "Time limit") {
                Picker("Time limit", selection: $recorder.timeLimitSeconds) {
                    ForEach(TimeLimitOption.all) { Text($0.label).tag($0.seconds) }
                }
                .labelsHidden()
                .fixedSize()
            }
            if let pid = recorder.selectedTarget?.runningPID {
                SettingsRow(title: "Attach to running app", subtitle: "pid \(String(pid))") {
                    Toggle("Attach to running app (pid \(String(pid)))", isOn: $recorder.attachIfRunning)
                        .labelsHidden()
                        .toggleStyle(.switch)
                        .controlSize(.small)
                }
            }
        }
    }
}

/// The selected Target's build, app, destination and dSYM, the instruments its preset leaves out, and a
/// warning when the destination can't record yet.
private struct TargetDetailsCard: View {
    let card: TargetCard

    var body: some View {
        VStack(alignment: .leading, spacing: Spacing.s) {
            Label("TARGET", systemImage: "iphone")
                .font(Typography.sectionLabel)
                .tracking(0.4)
                .foregroundStyle(.secondary)
                .padding(.horizontal, Spacing.xs)
            VStack(alignment: .leading, spacing: Spacing.xsm) {
                Grid(alignment: .leadingFirstTextBaseline, horizontalSpacing: Spacing.m, verticalSpacing: Spacing.xsm) {
                    ForEach(card.rows, id: \.title) { row in
                        detailRow(row.title, row.value)
                    }
                    detailRow("Built", card.builtAt.formatted(.relative(presentation: .named)))
                }
                if !card.notes.isEmpty || card.warning != nil {
                    Divider().padding(.vertical, Spacing.xxs)
                }
                ForEach(card.notes, id: \.self) { note in
                    Label(note, systemImage: "info.circle")
                        .font(Typography.caption)
                        .foregroundStyle(.secondary)
                        .fixedSize(horizontal: false, vertical: true)
                }
                if let warning = card.warning {
                    Label(warning, systemImage: "exclamationmark.triangle.fill")
                        .font(Typography.callout.weight(.medium))
                        .foregroundStyle(SeverityTone.severe.color)
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .cardSurface(padding: Spacing.m)
        }
    }

    private func detailRow(_ title: String, _ value: String) -> some View {
        GridRow {
            Text(title)
                .font(Typography.caption)
                .foregroundStyle(.secondary)
                .gridColumnAlignment(.leading)
            Text(value)
                .font(title == "Build id" ? Typography.codeCaption : Typography.callout)
                .textSelection(.enabled)
                .lineLimit(2)
        }
    }
}

/// Shown when discovery found no Target: why, and a checklist of what a recordable Target needs.
private struct EmptyTargetsCard: View {
    let hint: EmptyTargetsHint

    var body: some View {
        VStack(alignment: .leading, spacing: Spacing.m) {
            HStack(alignment: .top, spacing: Spacing.m) {
                Image(systemName: "iphone.slash")
                    .font(Typography.tileIcon)
                    .foregroundStyle(.secondary)
                    .frame(width: 32, height: 32)
                    .background(.quaternary, in: .rect(cornerRadius: Radius.inset))
                VStack(alignment: .leading, spacing: Spacing.xs) {
                    Text(hint.title).font(Typography.headline)
                    Text(hint.message)
                        .font(Typography.callout)
                        .foregroundStyle(.secondary)
                        .fixedSize(horizontal: false, vertical: true)
                }
            }
            Divider()
            VStack(alignment: .leading, spacing: Spacing.s) {
                ForEach(Array(hint.steps.enumerated()), id: \.offset) { index, step in
                    stepRow(step, number: index + 1, isNext: index == hint.nextStepIndex)
                }
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .cardSurface(padding: Spacing.l)
    }

    private func stepRow(_ step: EmptyTargetsHint.Step, number: Int, isNext: Bool) -> some View {
        HStack(spacing: Spacing.s) {
            Image(systemName: step.isDone ? "checkmark.circle.fill" : (isNext ? "\(number).circle.fill" : "\(number).circle"))
                .font(Typography.rowIcon)
                .foregroundStyle(step.isDone ? SeverityTone.positive.color : (isNext ? Color.accentColor : Color.secondary))
            Text(step.title)
                .font(Typography.callout.weight(isNext ? .semibold : .regular))
                .foregroundStyle(step.isDone || isNext ? .primary : .secondary)
        }
    }
}
