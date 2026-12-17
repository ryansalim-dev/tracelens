#if DEBUG
import AppKit
import SwiftUI

/// `--snapshot <dir>` (debug builds): after launch, renders each available
/// section of the main window to PNG, then quits. Used for UI checks without
/// screen-recording permission.
enum DebugSnapshots {
    @MainActor
    static func runIfRequested(model: WorkspaceModel) async {
        let args = ProcessInfo.processInfo.arguments
        guard let i = args.firstIndex(of: "--snapshot"), i + 1 < args.count else { return }
        let dir = URL(fileURLWithPath: args[i + 1], isDirectory: true)
        try? FileManager.default.createDirectory(at: dir, withIntermediateDirectories: true)
        try? await Task.sleep(for: .seconds(1))
        guard let window = NSApp.windows.first(where: { $0.isVisible && $0.canBecomeMain }) else {
            FileHandle.standardError.write(Data("snapshot: no window among \(NSApp.windows.map(\.title))\n".utf8))
            NSApp.terminate(nil)
            return
        }
        window.setFrame(NSRect(x: 80, y: 80, width: 1360, height: 860), display: true)
        for section in [WorkspaceSection.findings, .callTree, .hangs] {
            model.section = section
            if section == .hangs { model.selectedHangID = model.trace?.hangs.first?.id }
            try? await Task.sleep(for: .seconds(2))
            capture(window, to: dir.appendingPathComponent("\(section.rawValue).png"))
        }
        NSApp.terminate(nil)
    }

    @MainActor
    private static func capture(_ window: NSWindow, to url: URL) {
        guard let view = window.contentView?.superview ?? window.contentView,
              let rep = view.bitmapImageRepForCachingDisplay(in: view.bounds) else { return }
        view.cacheDisplay(in: view.bounds, to: rep)
        do { try rep.representation(using: .png, properties: [:])?.write(to: url) } catch {
            FileHandle.standardError.write(Data("snapshot: \(error)\n".utf8))
        }
    }
}
#endif
