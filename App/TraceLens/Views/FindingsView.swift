import SwiftUI
import TraceLensCore

struct FindingsView: View {
    let model: WorkspaceModel
    let trace: AnalyzedTrace

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                VerdictHeader(verdict: trace.verdict, metrics: trace.metrics)
                MetricCards(trace: trace)
                if trace.capabilities.analyzedPillars.isEmpty {
                    RawTOCView(toc: trace.rawTOC)
                } else {
                    FindingsList(model: model, trace: trace)
                }
            }
            .padding(20)
            .frame(maxWidth: 1100, alignment: .leading)
            .frame(maxWidth: .infinity)
        }
    }
}

private struct VerdictHeader: View {
    let verdict: HealthVerdict
    let metrics: TraceMetrics

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack(spacing: 10) {
                Text("VERDICT")
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(.secondary)
                Text(verdict.level.displayName.uppercased())
                    .font(.title2.weight(.bold))
                    .foregroundStyle(verdict.level.color)
            }
            Text(verdict.summary)
                .font(.callout)
                .foregroundStyle(.secondary)
                .textSelection(.enabled)
            if verdict.reasons.count > 1 {
                HStack(spacing: 14) {
                    ForEach(verdict.reasons, id: \.metric) { reason in
                        Label(reason.metric, systemImage: "circle.fill")
                            .labelStyle(ReasonLabelStyle(color: reason.level.color))
                            .help(reason.message)
                    }
                }
                .font(.caption)
            }
        }
    }
}

private struct ReasonLabelStyle: LabelStyle {
    let color: Color

    func makeBody(configuration: Configuration) -> some View {
        HStack(spacing: 4) {
            configuration.icon.foregroundStyle(color).imageScale(.small)
            configuration.title.foregroundStyle(.secondary)
        }
    }
}

private struct MetricCards: View {
    let trace: AnalyzedTrace

    var body: some View {
        let m = trace.metrics
        HStack(spacing: 12) {
            MetricCard(title: "Main Thread", value: Formatting.percent(m.mainThreadCPUPercent),
                       detail: "\(Formatting.ms(m.mainThreadSampledMs)) busy", available: trace.capabilities.hasTimeProfiler)
            MetricCard(title: "Hangs", value: "\(m.hangCount)",
                       detail: m.hangCount > 0 ? "worst \(Formatting.ms(m.worstHangMs)) · total \(Formatting.ms(m.totalHangMs))" : "none recorded",
                       available: trace.capabilities.hasHangs)
            MetricCard(title: "SwiftUI", value: "–", detail: trace.capabilities.hasSwiftUI ? "analyzed in M3" : "not recorded", available: false)
            MetricCard(title: "Concurrency", value: "–", detail: trace.capabilities.hasSwiftConcurrency ? "analyzed in M3" : "not recorded", available: false)
        }
    }
}

private struct MetricCard: View {
    let title: String
    let value: String
    let detail: String
    let available: Bool

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(title).font(.caption.weight(.semibold)).foregroundStyle(.secondary)
            Text(available ? value : "–")
                .font(.system(.title, design: .rounded).weight(.semibold))
                .monospacedDigit()
            Text(detail).font(.caption).foregroundStyle(.secondary).lineLimit(1)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(14)
        .glassEffect(in: .rect(cornerRadius: 14))
        .opacity(available ? 1 : 0.6)
    }
}

private struct FindingsList: View {
    let model: WorkspaceModel
    let trace: AnalyzedTrace

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("IMPACT-RANKED FINDINGS")
                .font(.caption.weight(.semibold))
                .foregroundStyle(.secondary)
            if trace.findings.isEmpty {
                ContentUnavailableView("No findings above the noise floor", systemImage: "checkmark.seal",
                                       description: Text("Nothing in this scope crossed TraceLens's thresholds."))
            }
            ForEach(Array(trace.findings.enumerated()), id: \.element.id) { index, finding in
                FindingCard(model: model, trace: trace, finding: finding, rank: index + 1)
            }
        }
    }
}

struct FindingCard: View {
    let model: WorkspaceModel
    let trace: AnalyzedTrace
    let finding: RankedFinding
    let rank: Int
    @State private var showsStack = false

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack(alignment: .firstTextBaseline, spacing: 8) {
                Text("#\(rank)").font(.headline).foregroundStyle(.secondary).monospacedDigit()
                SeverityTag(severity: finding.severity, pillar: finding.pillar)
                Text(finding.title)
                    .font(.headline)
                    .textSelection(.enabled)
                Spacer(minLength: 0)
                Text(finding.ruleID).font(.caption.monospaced()).foregroundStyle(.tertiary)
            }
            HStack(spacing: 6) {
                Text(finding.impactSummary).monospacedDigit()
                if let trigger = finding.triggerAppFrame {
                    Text("·").foregroundStyle(.tertiary)
                    Text(Formatting.shortSymbol(trigger.symbolName))
                        .font(.callout.monospaced())
                        .lineLimit(1)
                        .truncationMode(.middle)
                }
            }
            .font(.callout)
            .foregroundStyle(.secondary)

            Text(finding.explanation)
                .font(.callout)
                .fixedSize(horizontal: false, vertical: true)
            Text("Fix direction: \(finding.recommendation)")
                .font(.callout)
                .foregroundStyle(.secondary)
                .fixedSize(horizontal: false, vertical: true)

            if showsStack, let stack = finding.representativeStacks.first {
                StackListView(frames: stack)
                    .padding(.top, 4)
            }

            HStack(spacing: 8) {
                Button {
                    model.copyPrompt(for: finding)
                } label: {
                    Label("Copy Agent Prompt", systemImage: "doc.on.doc")
                }
                .buttonStyle(.glassProminent)
                Button(showsStack ? "Hide Stack" : "View Stack") { showsStack.toggle() }
                    .disabled(finding.representativeStacks.isEmpty)
                if let hang = linkedHang {
                    Button("Scope Time") { Task { await model.scope(toHang: hang) } }
                        .help("Re-analyze only the window around the linked hang")
                }
                if !finding.sourceSearchTerms.isEmpty {
                    Spacer()
                    Text(finding.sourceSearchTerms.prefix(4).joined(separator: "  "))
                        .font(.caption.monospaced())
                        .foregroundStyle(.tertiary)
                        .lineLimit(1)
                }
            }
            .controlSize(.small)
            .buttonStyle(.glass)
        }
        .padding(16)
        .background(.background.secondary, in: .rect(cornerRadius: 14))
        .overlay(alignment: .leading) {
            UnevenRoundedRectangle(topLeadingRadius: 14, bottomLeadingRadius: 14)
                .fill(finding.severity.color)
                .frame(width: 4)
        }
    }

    private var linkedHang: HangIncident? {
        trace.hangs.filter { finding.linkedIncidentIDs.contains($0.id) }.max { $0.durationMs < $1.durationMs }
    }
}

struct SeverityTag: View {
    let severity: IncidentSeverity
    let pillar: AnalysisPillar

    var body: some View {
        Text("\(severity.displayName.uppercased()) · \(pillar.displayName)")
            .font(.caption2.weight(.bold))
            .padding(.horizontal, 6)
            .padding(.vertical, 2)
            .background(severity.color.opacity(0.18), in: .capsule)
            .foregroundStyle(severity.color)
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
        .background(.background.tertiary, in: .rect(cornerRadius: 8))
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
            .background(tier.color.opacity(0.18), in: .rect(cornerRadius: 3))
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
        VStack(alignment: .leading, spacing: 8) {
            Text("RAW TABLE OF CONTENTS").font(.caption.weight(.semibold)).foregroundStyle(.secondary)
            Text(toc)
                .font(.caption.monospaced())
                .textSelection(.enabled)
                .padding(12)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(.background.secondary, in: .rect(cornerRadius: 8))
        }
    }
}
