import SwiftUI
import TraceLensCore

/// Findings triage split: an overview band (Verdict, metric tiles) above a ranked list beside the selected Finding.
struct FindingsView: View {
    let model: WorkspaceModel
    let trace: AnalyzedTrace

    var body: some View {
        VStack(spacing: 0) {
            FindingsOverviewBand(model: model, trace: trace)
            Divider()
            switch FindingsPresentation.content(for: trace) {
            case .rawTOC(let toc):
                ScrollView { RawTOCView(toc: toc).padding(Spacing.xl) }
            case .noFindings:
                NoFindingsView()
            case .findings(let rows):
                FindingsSplit(model: model, trace: trace, rows: rows)
            }
        }
        .background(Color(nsColor: .windowBackgroundColor))
    }
}

// MARK: - Overview band

/// Verdict with its Caveat chips, then metric tiles, then the timeline strip.
struct FindingsOverviewBand: View {
    let model: WorkspaceModel
    let trace: AnalyzedTrace

    var body: some View {
        VStack(alignment: .leading, spacing: Spacing.m + 2) {
            VerdictBlock(model: model, verdict: trace.verdict, caveats: CaveatChip.chips(for: trace.banners))
            HStack(alignment: .top, spacing: Spacing.m) {
                ForEach(MetricTiles.tiles(for: trace)) { tile in
                    MetricTileView(tile: tile)
                }
            }
            let timeline = TimelinePresentation.timeline(for: trace)
            TimelineStrip(timeline: timeline,
                          highlighted: TimelinePresentation.highlightedEventIDs(for: selectedFinding, in: timeline)) { hang in
                model.selectedHangID = hang
                model.section = .hangs
            } scopeTo: { window in
                Task { await model.scope(toTimeWindow: window.lowerBound, window.upperBound) }
            }
        }
        .padding(Spacing.l + 4)
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    /// The Finding the detail pane shows: the stored selection, or the top-ranked Finding.
    private var selectedFinding: RankedFinding? {
        let id = trace.findings.contains { $0.id == model.selectedFindingID }
            ? model.selectedFindingID : FindingsPresentation.initialSelection(for: trace)
        return trace.findings.first { $0.id == id }
    }
}

private struct VerdictBlock: View {
    let model: WorkspaceModel
    let verdict: HealthVerdict
    let caveats: [CaveatChip]

    var body: some View {
        VStack(alignment: .leading, spacing: Spacing.xs) {
            HStack(spacing: Spacing.s + 2) {
                Circle().fill(verdict.level.color).frame(width: 10, height: 10)
                Text(verdict.level.displayName)
                    .font(Typography.display)
                    .foregroundStyle(verdict.level.color)
                CaveatChipRow(model: model, chips: caveats)
                    .padding(.leading, Spacing.s)
            }
            Text(verdict.summary)
                .font(Typography.callout)
                .foregroundStyle(.secondary)
                .textSelection(.enabled)
                .fixedSize(horizontal: false, vertical: true)
        }
    }
}

private struct MetricTileView: View {
    let tile: MetricTile

    var body: some View {
        VStack(alignment: .leading, spacing: Spacing.xs) {
            HStack(spacing: Spacing.s) {
                Text(tile.title).font(Typography.sectionLabel).foregroundStyle(.secondary)
                if tile.kind == .comingSoon {
                    Spacer(minLength: 0)
                    ComingSoonBadge()
                }
            }
            if tile.kind == .comingSoon {
                Text(tile.value)
                    .font(Typography.callout.weight(.medium))
                    .foregroundStyle(.secondary)
                    .lineLimit(2)
                    .frame(minHeight: 31, alignment: .leading)
            } else {
                Text(tile.value).font(Typography.metric).foregroundStyle(tile.isAvailable ? .primary : .secondary)
            }
            Text(tile.detail).font(Typography.caption).foregroundStyle(.secondary).lineLimit(1)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .cardSurface(padding: Spacing.m + 2)
    }
}

// MARK: - List and detail

private struct FindingsSplit: View {
    let model: WorkspaceModel
    let trace: AnalyzedTrace
    let rows: [FindingRow]
    @FocusState private var listFocused: Bool

    var body: some View {
        HStack(spacing: 0) {
            List(rows, selection: selection) { row in
                FindingRowView(row: row).tag(row.id)
            }
            .listStyle(.inset)
            .scrollContentBackground(.hidden)
            .focused($listFocused)
            .frame(width: 400)
            Divider()
            ScrollView {
                if let finding {
                    FindingDetail(model: model, trace: trace, finding: finding)
                        .padding(Spacing.xl)
                        .frame(maxWidth: 820, alignment: .leading)
                        .frame(maxWidth: .infinity, alignment: .leading)
                }
            }
        }
        .onAppear { listFocused = true }
    }

    /// The stored selection, or the top Finding when nothing (or a Finding from another Result) is selected.
    private var selectedID: String? {
        if let id = model.selectedFindingID, rows.contains(where: { $0.id == id }) { return id }
        return rows.first?.id
    }

    private var selection: Binding<String?> {
        Binding(get: { selectedID }, set: { if let id = $0 { model.selectedFindingID = id } })
    }

    private var finding: RankedFinding? {
        trace.findings.first { $0.id == selectedID }
    }
}

private struct FindingRowView: View {
    let row: FindingRow

    var body: some View {
        HStack(spacing: Spacing.s + 2) {
            Text("\(row.rank)")
                .font(Typography.headline.monospacedDigit())
                .foregroundStyle(.tertiary)
                .frame(width: 20, alignment: .trailing)
            RoundedRectangle(cornerRadius: 2)
                .fill(row.severity.color)
                .frame(width: 4, height: 30)
            VStack(alignment: .leading, spacing: Spacing.xxs) {
                Text(row.title).font(Typography.body.weight(.medium)).lineLimit(1)
                Text(row.subtitle).font(Typography.caption).foregroundStyle(.secondary).monospacedDigit()
            }
        }
        .padding(.vertical, Spacing.xs)
        .help(row.title)
    }
}

private struct FindingDetail: View {
    let model: WorkspaceModel
    let trace: AnalyzedTrace
    let finding: RankedFinding

    var body: some View {
        VStack(alignment: .leading, spacing: Spacing.m + 2) {
            HStack(spacing: Spacing.s) {
                SeverityPill(severity: finding.severity)
                Text(finding.pillar.displayName).font(Typography.caption).foregroundStyle(.secondary)
                Spacer(minLength: Spacing.s)
                Text(finding.ruleID).font(Typography.codeCaption).foregroundStyle(.tertiary).textSelection(.enabled)
            }
            Text(finding.title)
                .font(Typography.title)
                .textSelection(.enabled)
                .fixedSize(horizontal: false, vertical: true)
            Text(finding.impactSummary)
                .font(Typography.callout.monospacedDigit())
                .foregroundStyle(.secondary)
                .textSelection(.enabled)
            HStack(spacing: Spacing.s) {
                Button {
                    model.copyPrompt(for: finding)
                } label: {
                    Label("Copy Agent Prompt", systemImage: "sparkles")
                }
                .buttonStyle(.primaryAction)
                .help("Copy a prompt for a coding agent to fix this Finding")
                if let hang = FindingsPresentation.scopeHang(for: finding, in: trace) {
                    Button("Scope to Hang") { Task { await model.scope(toHang: hang) } }
                        .buttonStyle(.bordered)
                        .help("Re-analyze only the window around the linked Hang at \(Formatting.number(Double(hang.startNs) / 1e9, decimals: 2))s")
                }
            }
            .padding(.vertical, Spacing.xs)

            DetailSection(title: "What happened", text: finding.explanation)
            DetailSection(title: "Fix direction", text: finding.recommendation)
            if let stack = finding.representativeStacks.first {
                VStack(alignment: .leading, spacing: Spacing.s) {
                    Text("Stack").font(Typography.sectionLabel).foregroundStyle(.secondary)
                    StackListView(frames: stack)
                }
            }
        }
    }
}

private struct DetailSection: View {
    let title: String
    let text: String

    var body: some View {
        VStack(alignment: .leading, spacing: Spacing.xs) {
            Text(title).font(Typography.sectionLabel).foregroundStyle(.secondary)
            Text(text)
                .font(Typography.callout)
                .textSelection(.enabled)
                .fixedSize(horizontal: false, vertical: true)
        }
    }
}

struct SeverityPill: View {
    let severity: IncidentSeverity

    var body: some View {
        Text(severity.displayName.uppercased())
            .font(.system(size: 10, weight: .heavy))
            .padding(.horizontal, Spacing.s - 2)
            .padding(.vertical, Spacing.xxs)
            .background(severity.color.opacity(0.18), in: .capsule)
            .foregroundStyle(severity.color)
    }
}

private struct NoFindingsView: View {
    var body: some View {
        VStack {
            ContentUnavailableView {
                Label("No Findings above the noise floor", systemImage: "checkmark.seal.fill")
                    .foregroundStyle(SeverityTone.positive.color)
            } description: {
                Text("Nothing in this Scope crossed TraceLens's thresholds.")
            }
            .frame(maxWidth: 460)
            .cardSurface(padding: Spacing.xl)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .padding(Spacing.xl)
    }
}

/// A pruned stack with tier badges; system runs are collapsed into one row.
struct StackListView: View {
    let frames: [CallTreeNode]

    var body: some View {
        VStack(alignment: .leading, spacing: 3) {
            ForEach(rows) { row in
                StackRowView(row: row)
            }
        }
        .padding(10)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(.background.tertiary, in: .rect(cornerRadius: Radius.inset))
    }

    private var rows: [StackRow] {
        var result: [StackRow] = []
        var collapsed = 0
        for (index, frame) in frames.enumerated() {
            let isLeaf = index == frames.count - 1
            let prevApp = index > 0 && frames[index - 1].tier == .app
            if frame.tier == .app || frame.tier == .thirdParty || isLeaf || prevApp {
                if collapsed > 0 {
                    result.append(StackRow(id: "c\(index)", frame: nil, collapsed: collapsed, isLeaf: false))
                    collapsed = 0
                }
                result.append(StackRow(id: "f\(index)", frame: frame, collapsed: 0, isLeaf: isLeaf))
            } else {
                collapsed += 1
            }
        }
        return result
    }
}

struct StackRow: Identifiable {
    let id: String
    let frame: CallTreeNode?
    let collapsed: Int
    let isLeaf: Bool
}

private struct StackRowView: View {
    let row: StackRow

    var body: some View {
        if let frame = row.frame {
            HStack(spacing: 6) {
                TierBadge(tier: frame.tier)
                Text(frame.symbolName)
                    .font(.caption.monospaced())
                    .lineLimit(1)
                    .truncationMode(.middle)
                    .textSelection(.enabled)
                if let location = frame.sourceLocation, location.line > 0 {
                    Text("\(location.fileName):\(location.line)")
                        .font(.caption2.monospaced())
                        .foregroundStyle(.secondary)
                }
                Spacer(minLength: 4)
                Text(row.isLeaf ? "leaf \(Formatting.ms(max(frame.selfTimeMs, frame.totalTimeMs)))" : Formatting.ms(frame.totalTimeMs))
                    .font(.caption2.monospaced())
                    .foregroundStyle(.secondary)
            }
        } else {
            Text("… \(row.collapsed) system frame\(row.collapsed == 1 ? "" : "s")")
                .font(.caption2)
                .foregroundStyle(.tertiary)
                .padding(.leading, 34)
        }
    }
}

struct TierBadge: View {
    let tier: FrameTier

    var body: some View {
        Text(shortName)
            .font(.system(size: 9, weight: .bold))
            .frame(width: 28)
            .padding(.vertical, 1)
            .background(tier.color.opacity(0.18), in: .rect(cornerRadius: Radius.badge))
            .foregroundStyle(tier.color)
    }

    private var shortName: String {
        switch tier {
        case .app: "APP"
        case .thirdParty: "3P"
        case .system: "SYS"
        case .unsymbolicated: "0x"
        }
    }
}

struct RawTOCView: View {
    let toc: String

    var body: some View {
        VStack(alignment: .leading, spacing: Spacing.s) {
            Label("No analyzable Pillars in this trace", systemImage: "doc.text.magnifyingglass")
                .font(Typography.headline)
            Text("TraceLens found no Time Profiler or Hangs data. Here is what the trace contains.")
                .font(Typography.callout)
                .foregroundStyle(.secondary)
            Text("RAW TABLE OF CONTENTS")
                .font(Typography.sectionLabel)
                .foregroundStyle(.secondary)
                .padding(.top, Spacing.s)
            Text(toc)
                .font(Typography.codeCaption)
                .textSelection(.enabled)
                .padding(Spacing.m)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(.background.secondary, in: .rect(cornerRadius: Radius.inset))
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .cardSurface(padding: Spacing.l)
    }
}
