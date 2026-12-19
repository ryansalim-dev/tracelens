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
        SettingsPage {
            SettingsCard(title: "Install", systemImage: "terminal",
                         footer: "Links point into this copy of TraceLens, so the CLI and skill update with the app. No admin rights needed.") {
                if let status = model.status {
                    LinkRow(title: "tracelens command", link: "~/.local/bin/tracelens", state: status.cli)
                    LinkRow(title: "Agent skill", link: "~/.claude/skills/tracelens", state: status.skill)
                } else {
                    ProgressView().controlSize(.small)
                }
            }

            if model.status?.appIsTranslocated == true {
                WarningCard {
                    Text("macOS is running this copy of TraceLens from a temporary location. Move TraceLens to your Applications folder and open it again before installing, or the links will break.")
                }
            }

            if let status = model.status, !status.binFolderOnPath {
                WarningCard {
                    VStack(alignment: .leading, spacing: Spacing.s) {
                        Text("~/.local/bin isn't on your PATH, so a new terminal won't find tracelens.")
                        Text("Add this line to your shell profile (e.g. ~/.zshrc), then open a new terminal:")
                            .foregroundStyle(.secondary)
                        HStack {
                            Text(Self.pathLine).font(Typography.code).textSelection(.enabled)
                            Spacer()
                            Button("Copy") {
                                NSPasteboard.general.clearContents()
                                NSPasteboard.general.setString(Self.pathLine, forType: .string)
                            }
                            .controlSize(.small)
                        }
                        .padding(Spacing.s)
                        .background(.quaternary.opacity(0.5), in: .rect(cornerRadius: Radius.inset))
                    }
                }
            }

            VStack(alignment: .leading, spacing: Spacing.s) {
                HStack {
                    Spacer()
                    Button("Check Again") { Task { await model.refresh() } }
                    Button(model.status?.cli == .notInstalled ? "Install" : "Re-install") {
                        model.install()
                    }
                    .keyboardShortcut(.defaultAction)
                    .disabled(model.status == nil || model.status?.appIsTranslocated == true || model.isWorking)
                }
                if let error = model.errorMessage {
                    Label(error, systemImage: "xmark.octagon.fill")
                        .font(Typography.callout)
                        .foregroundStyle(SeverityTone.critical.color)
                }
            }
        }
        .task { await model.refresh() }
    }

    static let pathLine = #"export PATH="$HOME/.local/bin:$PATH""#
}

/// A warning on a card, tinted with the Warning tone.
private struct WarningCard<Content: View>: View {
    @ViewBuilder var content: Content

    var body: some View {
        Label {
            content.font(Typography.callout).fixedSize(horizontal: false, vertical: true)
        } icon: {
            Image(systemName: "exclamationmark.triangle.fill").foregroundStyle(SeverityTone.warning.foreground)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .cardSurface(padding: Spacing.m)
    }
}

private struct LinkRow: View {
    let title: String
    let link: String
    let state: CLIInstaller.LinkState

    var body: some View {
        let row = CLILinkPresentation(link: link, state: state)
        SettingsRow(title: title, subtitle: row.detail) {
            Label(row.summary, systemImage: symbol)
                .font(Typography.callout.weight(.medium))
                .foregroundStyle(row.tone == .info ? Color.secondary : row.tone.foreground)
                .help(row.detail)
        }
    }

    private var symbol: String {
        switch state {
        case .installed: "checkmark.circle.fill"
        case .notInstalled, .notBundled: "circle.dashed"
        case .broken, .differentApp, .occupied: "exclamationmark.triangle.fill"
        }
    }
}
