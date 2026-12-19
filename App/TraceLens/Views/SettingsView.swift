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
        .frame(width: 560, height: 420)
        .onChange(of: model.settings) { _, _ in model.saveSettings() }
    }
}

private struct ModuleSettings: View {
    @Bindable var model: WorkspaceModel

    var body: some View {
        Form {
            Section {
                TextField("App module prefixes", text: list(\.appModulePrefixes), prompt: Text("e.g. MyAppCore, MyAppUI"))
                TextField("3rd-party SDK prefixes", text: list(\.thirdPartyModulePrefixes), prompt: Text("e.g. Firebase, Alamofire"))
            } footer: {
                Text("Comma-separated. The app's main executable always counts as App code; frameworks embedded in the app bundle count as 3rd-Party unless listed here.")
            }
            Section("Overrides") {
                let overrides = model.settings.analysis.classification.moduleOverrides.sorted { $0.key < $1.key }
                if overrides.isEmpty {
                    Text("Right-click a frame in the Call Tree to override its module.").foregroundStyle(.secondary)
                }
                ForEach(overrides, id: \.key) { module, tier in
                    HStack {
                        Text(module)
                        Spacer()
                        Text(tier.displayName).foregroundStyle(.secondary)
                        Button("Remove") { model.settings.analysis.classification.moduleOverrides[module] = nil }
                            .controlSize(.small)
                    }
                }
            }
            Section("Linked repositories") {
                ForEach(model.settings.repoRoots.sorted { $0.key < $1.key }, id: \.key) { process, path in
                    HStack {
                        Text(process)
                        Spacer()
                        Text(path).foregroundStyle(.secondary).lineLimit(1).truncationMode(.head)
                        Button("Remove") { model.settings.repoRoots[process] = nil }.controlSize(.small)
                    }
                }
                if model.settings.repoRoots.isEmpty {
                    Text("Link a repo from the Call Tree inspector to show source context.").foregroundStyle(.secondary)
                }
            }
        }
        .formStyle(.grouped)
    }

    private func list(_ keyPath: WritableKeyPath<ClassificationSettings, [String]>) -> Binding<String> {
        Binding(
            get: { model.settings.analysis.classification[keyPath: keyPath].joined(separator: ", ") },
            set: { model.settings.analysis.classification[keyPath: keyPath] = $0.split(separator: ",").map { $0.trimmingCharacters(in: .whitespaces) }.filter { !$0.isEmpty } }
        )
    }
}

private struct ThresholdSettings: View {
    @Bindable var model: WorkspaceModel

    var body: some View {
        Form {
            Section("Hangs") {
                row("Worst hang: needs attention at", \.worstHangWarningMs, unit: "ms")
                row("Worst hang: critical at", \.worstHangCriticalMs, unit: "ms")
                row("Hang rate: critical above", \.hangRateCriticalPerMin, unit: "/min")
            }
            Section("Hitches") {
                row("Hitch ratio: needs attention at", \.hitchRateWarningMsPerSec, unit: "ms/s")
                row("Hitch ratio: critical above", \.hitchRateCriticalMsPerSec, unit: "ms/s")
            }
            Section("Main thread") {
                row("Busy: needs attention at", \.mainThreadWarningPercent, unit: "%")
                row("Busy: critical above", \.mainThreadCriticalPercent, unit: "%")
            }
            Section {
                Button("Restore Apple Defaults") { model.settings.analysis.thresholds = HealthThresholds() }
            } footer: {
                Text("Thresholds apply to new analyses. Re-analyze (⌘R) to update the open result.")
            }
        }
        .formStyle(.grouped)
    }

    private func row(_ title: String, _ keyPath: WritableKeyPath<HealthThresholds, Double>, unit: String) -> some View {
        LabeledContent(title) {
            HStack {
                TextField(title, value: $model.settings.analysis.thresholds[dynamicMember: keyPath], format: .number)
                    .labelsHidden()
                    .frame(width: 70)
                Text(unit).foregroundStyle(.secondary).frame(width: 40, alignment: .leading)
            }
        }
    }
}

private struct PrivacySettings: View {
    @Bindable var model: WorkspaceModel
    @State private var cacheBytes: Int64 = 0

    var body: some View {
        Form {
            Section("Exports") {
                Toggle("Sanitize paths (strip /Users/<name>)", isOn: $model.settings.export.sanitizePaths)
                Toggle("Include source snippets", isOn: $model.settings.export.includeSourceSnippets)
                Picker("Default AI report size", selection: $model.settings.export.detail) {
                    ForEach(ExportOptions.Detail.allCases, id: \.self) { Text($0.rawValue.capitalized).tag($0) }
                }
            }
            Section("Cache") {
                LabeledContent("Disk usage", value: ByteCountFormatter.string(fromByteCount: cacheBytes, countStyle: .file))
                LabeledContent("Location", value: model.paths.root.path)
                Button("Clear Symbolicated Copies") {
                    try? model.paths.clearSymbolicatedCache()
                    cacheBytes = model.paths.cacheUsageBytes()
                }
            }
            Section {
                Text("TraceLens never uploads anything. Recording, parsing, symbolication and analysis all run locally with your Xcode toolchain.")
                    .foregroundStyle(.secondary)
            }
        }
        .formStyle(.grouped)
        .task { cacheBytes = model.paths.cacheUsageBytes() }
    }
}
