import AppKit
import Observation
import SwiftUI
import TraceLensCore

/// State behind the "CLI & Agent Skill" Settings tab: whether the links into this app bundle are in place.
@Observable
@MainActor
final class CLIInstallModel {
    private(set) var status: CLIInstaller.Status?
    private(set) var isWorking = false
    var errorMessage: String?

    private var searchPath: String?

    private func installer(searchPath: String) -> CLIInstaller {
        CLIInstaller(appBundle: Bundle.main.bundleURL,
                     homeDirectory: FileManager.default.homeDirectoryForCurrentUser,
                     searchPath: searchPath)
    }

    /// Re-reads the links; asks the login shell for its PATH the first time.
    func refresh() async {
        if searchPath == nil {
            let environment = ProcessInfo.processInfo.environment
            let shell = environment["SHELL"].flatMap { $0.isEmpty ? nil : $0 } ?? "/bin/zsh"
            searchPath = await CLIInstaller.loginShellPath(shell: shell, runner: ProcessSubprocessRunner())
                ?? environment["PATH"] ?? ""
        }
        status = installer(searchPath: searchPath ?? "").status()
    }

    func install() {
        isWorking = true
        defer { isWorking = false }
        do {
            status = try installer(searchPath: searchPath ?? "").install()
            errorMessage = nil
        } catch {
            errorMessage = error.localizedDescription
        }
    }
}

struct CLISettings: View {
    @State private var model = CLIInstallModel()

    var body: some View {
        Form {
            Section {
                if let status = model.status {
                    LinkRow(title: "tracelens command", link: "~/.local/bin/tracelens", state: status.cli)
                    LinkRow(title: "Agent skill", link: "~/.claude/skills/tracelens", state: status.skill)
                } else {
                    ProgressView().controlSize(.small)
                }
            } header: {
                Text("Install")
            } footer: {
                Text("Links point into this copy of TraceLens, so the CLI and skill update with the app. No admin rights needed.")
            }

            if model.status?.appIsTranslocated == true {
                Section {
                    Label {
                        Text("macOS is running this copy of TraceLens from a temporary location. Move TraceLens to your Applications folder and open it again before installing, or the links will break.")
                    } icon: {
                        Image(systemName: "exclamationmark.triangle.fill").foregroundStyle(.yellow)
                    }
                }
            }

            if let status = model.status, !status.binFolderOnPath {
                Section {
                    Label {
                        VStack(alignment: .leading, spacing: 6) {
                            Text("~/.local/bin isn't on your PATH, so a new terminal won't find tracelens.")
                            Text("Add this line to your shell profile (e.g. ~/.zshrc), then open a new terminal:")
                                .foregroundStyle(.secondary)
                            HStack {
                                Text(Self.pathLine).font(.system(.body, design: .monospaced)).textSelection(.enabled)
                                Spacer()
                                Button("Copy") {
                                    NSPasteboard.general.clearContents()
                                    NSPasteboard.general.setString(Self.pathLine, forType: .string)
                                }
                                .controlSize(.small)
                            }
                        }
                    } icon: {
                        Image(systemName: "exclamationmark.triangle.fill").foregroundStyle(.yellow)
                    }
                }
            }

            Section {
                HStack {
                    Button(model.status?.cli == .notInstalled ? "Install" : "Re-install") {
                        model.install()
                    }
                    .disabled(model.status == nil || model.status?.appIsTranslocated == true || model.isWorking)
                    Button("Check Again") { Task { await model.refresh() } }
                    Spacer()
                }
                if let error = model.errorMessage {
                    Text(error).foregroundStyle(.red)
                }
            }
        }
        .formStyle(.grouped)
        .task { await model.refresh() }
    }

    static let pathLine = #"export PATH="$HOME/.local/bin:$PATH""#
}

private struct LinkRow: View {
    let title: String
    let link: String
    let state: CLIInstaller.LinkState

    var body: some View {
        LabeledContent {
            Label(summary, systemImage: symbol)
                .foregroundStyle(color)
                .help(detail ?? summary)
        } label: {
            Text(title)
            Text(detail ?? link).lineLimit(1).truncationMode(.middle)
        }
    }

    private var summary: String {
        switch state {
        case .notInstalled: "Not installed"
        case .installed: "Installed"
        case .broken: "Broken link"
        case .differentApp: "Points at a different app"
        case .occupied: "Blocked by an existing file"
        case .notBundled: "Not bundled yet"
        }
    }

    private var detail: String? {
        switch state {
        case .broken(let destination): "\(link) → \(destination) (missing). Re-install to fix."
        case .differentApp(let destination): "\(link) → \(destination)"
        case .occupied: "\(link) is a real file; move it away to install."
        case .notBundled: "This build of TraceLens doesn't include the skill."
        case .notInstalled, .installed: nil
        }
    }

    private var symbol: String {
        switch state {
        case .installed: "checkmark.circle.fill"
        case .notInstalled, .notBundled: "circle.dashed"
        case .broken, .differentApp, .occupied: "exclamationmark.triangle.fill"
        }
    }

    private var color: Color {
        switch state {
        case .installed: .green
        case .notInstalled, .notBundled: .secondary
        case .broken, .differentApp, .occupied: .orange
        }
    }
}
