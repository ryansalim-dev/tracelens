import SwiftUI
import TraceLensCore

/// Toolbar control: "● Record ▾ (iPhone 17 Pro · HitchyCart)" when idle, a live timer and
/// Stop button while recording.
struct RecordButton: View {
    let recorder: RecordingModel
    @State private var showsPopover = false

    var body: some View {
        Group {
            switch recorder.phase {
            case .idle:
                Button { showsPopover = true } label: {
                    HStack(spacing: 6) {
                        Image(systemName: "record.circle").foregroundStyle(.red)
                        Text("Record")
                        if let target = recorder.selectedTarget {
                            Text(target.summary).foregroundStyle(.secondary).lineLimit(1)
                        }
                        Image(systemName: "chevron.down").font(.caption2)
                    }
                }
                .help("Record a new trace")
            case .starting(let step):
                HStack(spacing: 6) {
                    ProgressView().controlSize(.small)
                    Text(step).lineLimit(1)
                }
                .padding(.horizontal, 8)
            case .recording(let recording):
                LiveRecordingButton(recording: recording) { Task { await recorder.stop() } }
            case .stopping:
                HStack(spacing: 6) {
                    ProgressView().controlSize(.small)
                    Text("Finalizing trace…")
                }
                .padding(.horizontal, 8)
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

struct LiveRecordingButton: View {
    let recording: ActiveRecording
    let stop: () -> Void

    var body: some View {
        Button(action: stop) {
            HStack(spacing: 6) {
                Image(systemName: "circle.fill")
                    .foregroundStyle(.red)
                    .symbolEffect(.pulse, options: .repeating)
                TimelineView(.periodic(from: recording.startedAt, by: 1)) { context in
                    Text(Self.elapsed(from: recording.startedAt, to: context.date))
                        .monospacedDigit()
                }
                Text(recording.label).lineLimit(1)
                Text("Stop").fontWeight(.semibold)
            }
        }
        .help("Stop on \(recording.destinationName) and analyze. Instruments: \(recording.instruments.joined(separator: ", "))")
    }

    static func elapsed(from start: Date, to now: Date) -> String {
        let seconds = max(0, Int(now.timeIntervalSince(start)))
        return String(format: "%02d:%02d", seconds / 60, seconds % 60)
    }
}

struct RecordPopover: View {
    @Bindable var recorder: RecordingModel
    let dismiss: () -> Void
    /// Off in `--snapshot` runs, which show synthetic Targets instead of this Mac's.
    var discoversOnAppear = true

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack {
                Text("New Recording").font(.headline)
                Spacer()
                Button {
                    Task { await recorder.refreshTargets() }
                } label: {
                    Label("Refresh", systemImage: "arrow.clockwise")
                }
                .labelStyle(.iconOnly)
                .disabled(recorder.isDiscovering)
            }

            if recorder.isDiscovering && recorder.discovery.targets.isEmpty {
                HStack { ProgressView().controlSize(.small); Text("Looking for simulators, devices and builds…") }
                    .foregroundStyle(.secondary)
            } else if recorder.discovery.targets.isEmpty {
                EmptyTargetsHint(discovery: recorder.discovery)
            } else {
                Form {
                    Picker("Target", selection: $recorder.selectedTargetID) {
                        ForEach(recorder.discovery.targets) { target in
                            TargetRow(target: target).tag(Optional(target.buildID))
                        }
                    }
                    TextField("Flow label", text: $recorder.label, prompt: Text("e.g. Checkout Flow"))
                    Picker("Pillars", selection: $recorder.preset) {
                        ForEach(RecordingPreset.allCases) { Text($0.displayName).tag($0) }
                    }
                    Picker("Time limit", selection: $recorder.timeLimitSeconds) {
                        Text("None (stop manually)").tag(Int?.none)
                        ForEach([15, 30, 60, 120], id: \.self) { Text("\($0) s").tag(Optional($0)) }
                    }
                    if let pid = recorder.selectedTarget?.runningPID {
                        Toggle("Attach to running app (pid \(pid))", isOn: $recorder.attachIfRunning)
                    }
                }
                .formStyle(.columns)

                if let target = recorder.selectedTarget {
                    TargetDetails(target: target, preset: recorder.preset)
                }
            }

            ForEach(recorder.discovery.warnings, id: \.self) { warning in
                Label(warning, systemImage: "exclamationmark.triangle").font(.caption).foregroundStyle(.secondary)
            }

            HStack {
                Spacer()
                Button("Cancel", action: dismiss)
                Button {
                    dismiss()
                    Task { await recorder.start() }
                } label: {
                    Label("Start Recording", systemImage: "record.circle")
                }
                .buttonStyle(.glassProminent)
                .tint(.red)
                .keyboardShortcut(.defaultAction)
                .disabled(recorder.selectedTarget?.destination.isReady != true)
            }
        }
        .padding(18)
        .frame(width: 460)
        .task { if discoversOnAppear { await recorder.refreshTargets() } }
    }
}

private struct TargetRow: View {
    let target: RecordTarget

    var body: some View {
        Text("\(target.build.displayName) · \(target.destination.name)\(target.runningPID != nil ? " (running)" : "")")
    }
}

private struct TargetDetails: View {
    let target: RecordTarget
    let preset: RecordingPreset

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            detail("Build id", target.buildID)
            detail("App", "\(target.build.bundleID) · \(target.build.configuration)")
            detail("Built", target.build.modifiedAt.formatted(.relative(presentation: .named)))
            detail("Destination", "\(target.destination.displayName)\(target.destination.isSimulator ? " · Simulator" : "")")
            detail("dSYM", target.build.dsymPath.map { URL(fileURLWithPath: $0).lastPathComponent + " (linked automatically)" } ?? "none found next to the app")
            ForEach(RecordingPlan.make(preset: preset, simulator: target.destination.isSimulator, available: nil).notes, id: \.self) { note in
                Label(note, systemImage: "info.circle").font(.caption).foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
            }
            if target.destination.developerModeEnabled == false {
                Label("Developer Mode is off on this device.", systemImage: "exclamationmark.triangle").foregroundStyle(.orange)
            } else if target.destination.state == .offline {
                Label("This device is offline. Connect and unlock it.", systemImage: "exclamationmark.triangle").foregroundStyle(.orange)
            }
        }
        .font(.callout)
        .padding(10)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(.background.secondary, in: .rect(cornerRadius: Radius.inset))
    }

    private func detail(_ title: String, _ value: String) -> some View {
        HStack(alignment: .firstTextBaseline) {
            Text(title).foregroundStyle(.secondary).frame(width: 84, alignment: .leading)
            Text(value).textSelection(.enabled).lineLimit(2)
        }
    }
}

private struct EmptyTargetsHint: View {
    let discovery: DiscoveryResult

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text("Nothing to record yet").font(.callout.weight(.semibold))
            Text(hint).font(.callout).foregroundStyle(.secondary).fixedSize(horizontal: false, vertical: true)
        }
    }

    private var hint: String {
        if discovery.destinations.isEmpty {
            return "Boot a simulator or connect a device with Developer Mode on, then refresh."
        }
        if discovery.builds.isEmpty {
            return "Build your app in Xcode first. TraceLens looks for recent builds in DerivedData."
        }
        return "None of the recent builds match a booted simulator or a connected device (simulator builds need a simulator, device builds need a device)."
    }
}
