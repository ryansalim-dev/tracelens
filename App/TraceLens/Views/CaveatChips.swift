import SwiftUI
import TraceLensCore

/// The trace's Caveats as small chips beside the Verdict. Each chip opens a popover with the full message.
struct CaveatChipRow: View {
    let model: WorkspaceModel
    let chips: [CaveatChip]

    var body: some View {
        if !chips.isEmpty {
            HStack(spacing: Spacing.s) {
                ForEach(chips) { chip in
                    CaveatChipButton(model: model, chip: chip)
                }
            }
        }
    }
}

/// The trace's Caveat chips in a strip across the top of a view that has no Verdict (Call Tree, Hangs),
/// so Caveats such as "Unsymbolicated" and its "Attach dSYM…" stay in reach there. Nothing when there are none.
struct CaveatChipBar: View {
    let model: WorkspaceModel
    let trace: AnalyzedTrace

    var body: some View {
        let chips = CaveatChip.chips(for: trace.banners)
        if !chips.isEmpty {
            VStack(spacing: 0) {
                HStack(spacing: Spacing.s) {
                    CaveatChipRow(model: model, chips: chips)
                    Spacer(minLength: 0)
                }
                .padding(.horizontal, Spacing.m)
                .padding(.vertical, Spacing.s)
                Divider()
            }
        }
    }
}

private struct CaveatChipButton: View {
    let model: WorkspaceModel
    let chip: CaveatChip
    @State private var isPresented = false

    var body: some View {
        Button { isPresented.toggle() } label: {
            Label(chip.title, systemImage: chip.icon.systemImage)
                .font(Typography.caption.weight(.medium))
                .padding(.horizontal, Spacing.s)
                .padding(.vertical, Spacing.xs)
                .foregroundStyle(chip.tone.foreground)
                .background(chip.tone.color.pillFill, in: .capsule)
                .overlay(Capsule().strokeBorder(chip.tone.color.opacity(0.35), lineWidth: 0.5))
                .contentShape(.capsule)
        }
        .buttonStyle(.plain)
        .help("Caveat: \(chip.message)")
        .popover(isPresented: $isPresented, arrowEdge: .bottom) {
            CaveatPopover(model: model, chip: chip, isPresented: $isPresented)
        }
        #if DEBUG
        .onAppear { if DebugSnapshots.presentedCaveat == chip.title { isPresented = true } }
        #endif
    }
}

private struct CaveatPopover: View {
    let model: WorkspaceModel
    let chip: CaveatChip
    @Binding var isPresented: Bool

    var body: some View {
        VStack(alignment: .leading, spacing: Spacing.s) {
            Label("CAVEAT · \(chip.title.uppercased())", systemImage: chip.icon.systemImage)
                .font(Typography.sectionLabel)
                .foregroundStyle(chip.tone.foreground)
            Text(chip.message)
                .font(Typography.callout)
                .textSelection(.enabled)
                .fixedSize(horizontal: false, vertical: true)
            if chip.offersAttachDSYM {
                Button("Attach dSYM…") {
                    isPresented = false
                    if let url = ImportPanel.chooseDSYM() { Task { await model.attachDSYM(url) } }
                }
                .controlSize(.small)
                .frame(maxWidth: .infinity, alignment: .trailing)
            }
        }
        .padding(Spacing.l)
        .frame(width: 320, alignment: .leading)
    }
}

extension CaveatChip.Icon {
    var systemImage: String {
        switch self {
        case .simulator: "iphone.gen3"
        case .unsymbolicated: "questionmark.diamond"
        case .missingTrack: "exclamationmark.triangle"
        case .unsupportedTemplate: "doc.text.magnifyingglass"
        case .notAnalyzed: "hourglass"
        case .info: "info.circle"
        }
    }
}
