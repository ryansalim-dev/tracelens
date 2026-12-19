import SwiftUI
import TraceLensCore

/// The dashboard welcome shown when no Result is open: Record and Import as two large actions, recent Results to
/// reopen, and the privacy line. Dropping a .trace anywhere on the window still imports it (`ContentView`).
struct EmptyStateView: View {
    let model: WorkspaceModel

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: Spacing.xl) {
                header
                HStack(spacing: Spacing.l) {
                    RecordAction(recorder: model.recorder)
                    ActionCard(systemImage: "square.and.arrow.down", tint: .accentColor,
                               title: "Import .trace…",
                               detail: "Open an Instruments trace, or drop one anywhere on this window.") {
                        ImportPanel.present(model: model)
                    }
                    .help("Import an Instruments .trace file (⌘O)")
                }
                recentResults
                privacyLine
            }
            .frame(maxWidth: 680, alignment: .leading)
            .padding(Spacing.xxl)
            .frame(maxWidth: .infinity)
        }
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: Spacing.xs) {
            Text("Start with a trace").font(Typography.display)
            Text("TraceLens triages Instruments traces: Time Profiler and Hangs today, SwiftUI and Swift Concurrency next.")
                .font(Typography.callout)
                .foregroundStyle(.secondary)
        }
    }

    @ViewBuilder private var recentResults: some View {
        let recent = EmptyStatePresentation.recentResults(from: model.results)
        if !recent.isEmpty {
            VStack(alignment: .leading, spacing: Spacing.s) {
                Text("RECENT RESULTS")
                    .font(Typography.sectionLabel)
                    .foregroundStyle(.secondary)
                VStack(spacing: 0) {
                    ForEach(recent) { result in
                        RecentResultRow(result: result) {
                            Task { await model.open(resultID: result.id) }
                        }
                        if result.id != recent.last?.id { Divider().padding(.leading, Spacing.xl + Spacing.s) }
                    }
                }
                .cardSurface()
            }
        }
    }

    private var privacyLine: some View {
        Label("Analysis runs locally. Nothing leaves your Mac.", systemImage: "lock.shield")
            .font(Typography.callout)
            .foregroundStyle(.secondary)
    }
}

/// The Record action: opens the same Record popover as the toolbar, anchored on this card.
private struct RecordAction: View {
    let recorder: RecordingModel
    @State private var showsPopover = false

    var body: some View {
        ActionCard(systemImage: "record.circle", tint: .red, title: title, detail: detail) {
            showsPopover = true
        }
        .disabled(recorder.isBusy)
        .help("Record a new trace")
        .popover(isPresented: $showsPopover, arrowEdge: .bottom) {
            RecordPopover(recorder: recorder) { showsPopover = false }
        }
    }

    private var title: String { recorder.isBusy ? "Recording…" : "Record…" }

    private var detail: String {
        if let target = recorder.selectedTarget { return "Record a Flow on \(target.summary)." }
        return "Record a Flow on a simulator, device or Mac app."
    }
}

/// A large, card-styled action button.
private struct ActionCard: View {
    let systemImage: String
    let tint: Color
    let title: String
    let detail: String
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            VStack(alignment: .leading, spacing: Spacing.s) {
                Image(systemName: systemImage)
                    .font(.system(size: 28, weight: .medium))
                    .foregroundStyle(tint)
                    .frame(height: Spacing.xxl + Spacing.xs, alignment: .leading)
                Text(title).font(Typography.title)
                Text(detail)
                    .font(Typography.callout)
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.leading)
                    .fixedSize(horizontal: false, vertical: true)
            }
            .frame(maxWidth: .infinity, minHeight: 120, alignment: .topLeading)
            .contentShape(.rect)
            .cardSurface(padding: Spacing.l + Spacing.xs)
        }
        .buttonStyle(PressableCardStyle())
    }
}

private struct PressableCardStyle: ButtonStyle {
    @Environment(\.isEnabled) private var isEnabled

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .opacity(isEnabled ? (configuration.isPressed ? 0.75 : 1) : 0.5)
            .scaleEffect(configuration.isPressed ? 0.99 : 1)
    }
}

private struct RecentResultRow: View {
    let result: EmptyStatePresentation.RecentResult
    let open: () -> Void

    var body: some View {
        Button(action: open) {
            HStack(spacing: Spacing.m) {
                VerdictDot(level: result.record.healthLevel)
                    .frame(width: Spacing.xl - Spacing.m)
                VStack(alignment: .leading, spacing: Spacing.xxs) {
                    Text(result.title).font(Typography.body).lineLimit(1)
                    Text(result.detail).font(Typography.caption).foregroundStyle(.secondary).lineLimit(1)
                }
                Spacer(minLength: Spacing.m)
                Text(result.record.createdAt.formatted(.relative(presentation: .named)))
                    .font(Typography.caption)
                    .foregroundStyle(.secondary)
                Image(systemName: "chevron.right")
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(.tertiary)
            }
            .padding(.horizontal, Spacing.m)
            .padding(.vertical, Spacing.s + Spacing.xxs)
            .contentShape(.rect)
        }
        .buttonStyle(.plain)
        .help("\(result.record.resultID): \(result.record.verdictSummary)")
    }
}
