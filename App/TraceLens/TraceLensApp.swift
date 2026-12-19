import SwiftUI
import TraceLensCore

@main
struct TraceLensApp: App {
    @State private var model = WorkspaceModel()

    var body: some Scene {
        Window("TraceLens", id: "workspace") {
            ContentView(model: model)
                .frame(minWidth: 1000, minHeight: 640)
                .modifier(LaunchTasks(model: model))
                .onOpenURL { url in
                    guard url.pathExtension == "trace" else { return }
                    Task { await model.importTrace(url) }
                }
        }
        .commands {
            CommandGroup(replacing: .newItem) {
                Button("Import .trace…") { ImportPanel.present(model: model) }
                    .keyboardShortcut("o")
            }
            CommandMenu("Analysis") {
                Button("Re-analyze") { Task { await model.reanalyze() } }
                    .keyboardShortcut("r")
                    .disabled(model.trace == nil || model.isAnalyzing)
                Divider()
                Button("Copy for AI (Standard)") { model.copyAIBundle(detail: .standard) }
                    .keyboardShortcut("c", modifiers: [.command, .shift])
                    .disabled(model.trace == nil)
            }
        }

        Settings {
            SettingsView(model: model)
        }
    }
}

/// Work done once the workspace window appears: load history, open `--import <trace>`, then run the debug
/// `--snapshot` mode. A modifier so it can reach `openSettings` for the Settings snapshots.
private struct LaunchTasks: ViewModifier {
    let model: WorkspaceModel
    @Environment(\.openSettings) private var openSettings

    func body(content: Content) -> some View {
        content.task {
            await model.refreshResults()
            model.recorder.startWatching()
            // `TraceLens --import /path/to.trace` opens a trace on launch.
            let args = ProcessInfo.processInfo.arguments
            if let i = args.firstIndex(of: "--import"), i + 1 < args.count {
                await model.importTrace(URL(fileURLWithPath: args[i + 1]))
            }
            #if DEBUG
            await DebugSnapshots.runIfRequested(model: model, openSettings: { openSettings() })
            #endif
        }
    }
}

enum ImportPanel {
    @MainActor
    static func present(model: WorkspaceModel) {
        let panel = NSOpenPanel()
        panel.allowedContentTypes = [.init(filenameExtension: "trace") ?? .package]
        panel.canChooseDirectories = false
        panel.treatsFilePackagesAsDirectories = false
        panel.message = "Choose an Instruments .trace file"
        guard panel.runModal() == .OK, let url = panel.url else { return }
        Task { await model.importTrace(url) }
    }

    @MainActor
    static func chooseFolder(message: String) -> URL? {
        let panel = NSOpenPanel()
        panel.canChooseDirectories = true
        panel.canChooseFiles = false
        panel.message = message
        return panel.runModal() == .OK ? panel.url : nil
    }

    @MainActor
    static func chooseDSYM() -> URL? {
        let panel = NSOpenPanel()
        panel.canChooseDirectories = true
        panel.canChooseFiles = true
        panel.treatsFilePackagesAsDirectories = false
        panel.message = "Choose a .dSYM bundle, or a folder containing dSYMs"
        return panel.runModal() == .OK ? panel.url : nil
    }
}
