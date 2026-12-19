import SwiftUI
import TraceLensCore

/// The Settings tabs, in order. The open tab lives on `WorkspaceModel.settingsTab`.
enum SettingsTab: String, CaseIterable, Hashable {
    case modules, thresholds, privacy, cli
}

struct SettingsView: View {
    @Bindable var model: WorkspaceModel

    var body: some View {
        TabView(selection: $model.settingsTab) {
            Tab("Modules", systemImage: "square.stack.3d.up", value: .modules) {
                ModuleSettings(model: model)
            }
            Tab("Thresholds", systemImage: "gauge.with.dots.needle.67percent", value: .thresholds) {
                ThresholdSettings(model: model)
            }
            Tab("Privacy & Cache", systemImage: "lock.shield", value: .privacy) {
                PrivacySettings(model: model)
            }
            Tab("CLI & Agent Skill", systemImage: "terminal", value: .cli) {
                CLISettings()
            }
        }
        .frame(width: 600, height: 480)
        .onChange(of: model.settings) { _, _ in model.saveSettings() }
    }
}

// MARK: - Shared layout

/// One Settings tab: a scrolling column of cards on the window background.
struct SettingsPage<Content: View>: View {
    @ViewBuilder var content: Content

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: Spacing.xl) {
                content
            }
            .padding(Spacing.xl)
            .frame(maxWidth: .infinity, alignment: .leading)
        }
        .background(Color(nsColor: .windowBackgroundColor))
    }
}

/// A titled group of settings: a small uppercase label, the rows on a card, then an optional footnote.
struct SettingsCard<Content: View>: View {
    var title: String?
    var systemImage: String?
    var footer: String?
    @ViewBuilder var content: Content

    var body: some View {
        VStack(alignment: .leading, spacing: Spacing.s) {
            if let title {
                Label {
                    Text(title.uppercased())
                } icon: {
                    if let systemImage { Image(systemName: systemImage) }
                }
                .font(Typography.sectionLabel)
                .tracking(0.4)
                .foregroundStyle(.secondary)
                .padding(.horizontal, Spacing.xs)
            }
            VStack(alignment: .leading, spacing: 0) {
                Group(subviews: content) { rows in
                    ForEach(Array(rows.enumerated()), id: \.element.id) { index, row in
                        if index > 0 { Divider() }
                        row.padding(.vertical, Spacing.s + Spacing.xxs)
                    }
                }
            }
            .padding(.horizontal, Spacing.m)
            .frame(maxWidth: .infinity, alignment: .leading)
            .cardSurface()
            if let footer {
                Text(footer)
                    .font(Typography.caption)
                    .foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
                    .padding(.horizontal, Spacing.xs)
            }
        }
    }
}

/// A row with its label on the left and the control or value on the right.
struct SettingsRow<Control: View>: View {
    var title: String
    var subtitle: String?
    @ViewBuilder var control: Control

    var body: some View {
        HStack(spacing: Spacing.m) {
            VStack(alignment: .leading, spacing: Spacing.xxs) {
                Text(title).font(Typography.body)
                if let subtitle {
                    Text(subtitle)
                        .font(Typography.caption)
                        .foregroundStyle(.secondary)
                        .lineLimit(1)
                        .truncationMode(.middle)
                }
            }
            Spacer(minLength: Spacing.s)
            control
        }
    }
}

/// The muted line shown in a card that has no rows yet.
struct SettingsEmptyRow: View {
    var text: String

    var body: some View {
        Text(text).font(Typography.callout).foregroundStyle(.secondary)
    }
}

// MARK: - Modules

private struct ModuleSettings: View {
    @Bindable var model: WorkspaceModel

    var body: some View {
        SettingsPage {
            SettingsCard(title: "Module prefixes", systemImage: "square.stack.3d.up",
                         footer: "Comma-separated. The app's main executable always counts as App code; frameworks embedded in the app bundle count as 3rd-Party unless listed here.") {
                SettingsRow(title: "App modules") {
                    TextField("App module prefixes", text: list(\.appModulePrefixes), prompt: Text("e.g. MyAppCore, MyAppUI"))
                        .labelsHidden()
                        .frame(width: 260)
                }
                SettingsRow(title: "3rd-party SDKs") {
                    TextField("3rd-party SDK prefixes", text: list(\.thirdPartyModulePrefixes), prompt: Text("e.g. Firebase, Alamofire"))
                        .labelsHidden()
                        .frame(width: 260)
                }
            }
            SettingsCard(title: "Overrides", systemImage: "arrow.triangle.swap") {
                let overrides = model.settings.analysis.classification.moduleOverrides.sorted { $0.key < $1.key }
                if overrides.isEmpty {
                    SettingsEmptyRow(text: "Right-click a frame in the Call Tree to override its module.")
                }
                ForEach(overrides, id: \.key) { module, tier in
                    SettingsRow(title: module) {
                        Text(tier.displayName)
                            .font(Typography.caption.weight(.semibold))
                            .foregroundStyle(tier.color)
                        Button("Remove") { model.settings.analysis.classification.moduleOverrides[module] = nil }
                            .controlSize(.small)
                    }
                }
            }
            SettingsCard(title: "Linked repositories", systemImage: "folder") {
                let roots = model.settings.repoRoots.sorted { $0.key < $1.key }
                if roots.isEmpty {
                    SettingsEmptyRow(text: "Link a repo from the Call Tree inspector to show source context.")
                }
                ForEach(roots, id: \.key) { process, path in
                    SettingsRow(title: process, subtitle: path) {
                        Button("Remove") { model.settings.repoRoots[process] = nil }.controlSize(.small)
                    }
                }
            }
        }
    }

    private func list(_ keyPath: WritableKeyPath<ClassificationSettings, [String]>) -> Binding<String> {
        Binding(
            get: { ModulePrefixList.text(model.settings.analysis.classification[keyPath: keyPath]) },
            set: { model.settings.analysis.classification[keyPath: keyPath] = ModulePrefixList.parse($0) }
        )
    }
}

// MARK: - Thresholds

private struct ThresholdSettings: View {
    @Bindable var model: WorkspaceModel

    var body: some View {
        SettingsPage {
            SettingsCard(title: "Hangs", systemImage: "hourglass") {
                row("Worst hang: needs attention at", \.worstHangWarningMs, unit: "ms", tone: .warning)
                row("Worst hang: critical at", \.worstHangCriticalMs, unit: "ms", tone: .critical)
                row("Hang rate: critical above", \.hangRateCriticalPerMin, unit: "/min", tone: .critical)
            }
            SettingsCard(title: "Hitches", systemImage: "film.stack") {
                row("Hitch ratio: needs attention at", \.hitchRateWarningMsPerSec, unit: "ms/s", tone: .warning)
                row("Hitch ratio: critical above", \.hitchRateCriticalMsPerSec, unit: "ms/s", tone: .critical)
            }
            SettingsCard(title: "Main thread", systemImage: "cpu",
                         footer: "Thresholds apply to new analyses. Re-analyze (⌘R) to update the open result.") {
                row("Busy: needs attention at", \.mainThreadWarningPercent, unit: "%", tone: .warning)
                row("Busy: critical above", \.mainThreadCriticalPercent, unit: "%", tone: .critical)
            }
            HStack {
                Spacer()
                Button("Restore Apple Defaults") { model.settings.analysis.thresholds = HealthThresholds() }
            }
        }
    }

    private func row(_ title: String, _ keyPath: WritableKeyPath<HealthThresholds, Double>, unit: String,
                     tone: SeverityTone) -> some View {
        SettingsRow(title: title) {
            Circle().fill(tone.color).frame(width: Spacing.s, height: Spacing.s)
            TextField(title, value: $model.settings.analysis.thresholds[dynamicMember: keyPath], format: .number)
                .labelsHidden()
                .multilineTextAlignment(.trailing)
                .monospacedDigit()
                .frame(width: 70)
            Text(unit).font(Typography.callout).foregroundStyle(.secondary).frame(width: 40, alignment: .leading)
        }
    }
}

// MARK: - Privacy & Cache

private struct PrivacySettings: View {
    @Bindable var model: WorkspaceModel
    @State private var cacheBytes: Int64 = 0

    var body: some View {
        SettingsPage {
            SettingsCard(title: "Exports", systemImage: "square.and.arrow.up") {
                SettingsRow(title: "Sanitize paths", subtitle: "Strip /Users/<name>") {
                    Toggle("Sanitize paths (strip /Users/<name>)", isOn: $model.settings.export.sanitizePaths)
                        .labelsHidden().toggleStyle(.switch).controlSize(.small)
                }
                SettingsRow(title: "Include source snippets") {
                    Toggle("Include source snippets", isOn: $model.settings.export.includeSourceSnippets)
                        .labelsHidden().toggleStyle(.switch).controlSize(.small)
                }
                SettingsRow(title: "Default AI report size") {
                    Picker("Default AI report size", selection: $model.settings.export.detail) {
                        ForEach(ExportOptions.Detail.allCases, id: \.self) { Text($0.rawValue.capitalized).tag($0) }
                    }
                    .labelsHidden()
                    .fixedSize()
                }
            }
            SettingsCard(title: "Cache", systemImage: "internaldrive") {
                SettingsRow(title: "Disk usage") {
                    Text(ByteCountFormatter.string(fromByteCount: cacheBytes, countStyle: .file))
                        .font(Typography.body.monospacedDigit())
                        .foregroundStyle(.secondary)
                    Button("Clear Symbolicated Copies") {
                        try? model.paths.clearSymbolicatedCache()
                        cacheBytes = model.paths.cacheUsageBytes()
                    }
                    .controlSize(.small)
                }
                SettingsRow(title: "Location") {
                    Text(model.paths.root.path)
                        .font(Typography.codeCaption)
                        .foregroundStyle(.secondary)
                        .lineLimit(1)
                        .truncationMode(.head)
                        .textSelection(.enabled)
                }
            }
            Label("TraceLens never uploads anything. Recording, parsing, symbolication and analysis all run locally with your Xcode toolchain.",
                  systemImage: "lock.shield")
                .font(Typography.callout)
                .foregroundStyle(.secondary)
                .fixedSize(horizontal: false, vertical: true)
                .frame(maxWidth: .infinity, alignment: .leading)
                .cardSurface(padding: Spacing.m)
        }
        .task { cacheBytes = model.paths.cacheUsageBytes() }
    }
}
