#if DEBUG
import AppKit
import SwiftUI
import TraceLensCore

/// `--snapshot <dir>` (debug builds): after launch, puts the app through every shot below, writes each to
/// `<dir>/<shot>-<light|dark>.png`, then quits. Used for UI checks without screen-recording permission.
///
///     TRACELENS_HOME=/tmp/tl TraceLens --import fixture.trace --snapshot /tmp/shots \
///         [--snapshot-appearance light|dark|both] [--snapshot-only findings,settings]
///
/// To capture a new screen, add a `Shot` case, give it a name, and say how to reach it in `prepare`.
enum DebugSnapshots {
    enum Shot {
        case section(WorkspaceSection)
        /// Findings with one synthetic Caveat of every kind and the unsymbolicated popover open (#20).
        case caveats
        /// Call Tree or Hangs with the same synthetic Caveats in the chip bar across the top.
        case sectionCaveats(WorkspaceSection)
        /// Findings with the second-ranked Finding selected, so the timeline dims incidents it doesn't link.
        case findingSelected
        case emptyState
        case settings(SettingsTab)
        /// Results History with a scoped Result nested under the imported one.
        case history
        /// The Scope chip with a time window set (× shown), and its popover.
        case scopeChip
        case scopePopover
        /// A timeline drag in progress (a simulated selection overlay over 5.2–9.1s), then the Result it re-analyzes to.
        case timelineDrag
        case timelineScoped
        /// The Record popover with a synthetic simulator Target (never this Mac's real simulators or devices).
        case recordPopover
        /// The Record popover's empty-Targets hint: a booted simulator but no builds.
        case recordPopoverEmpty
        /// The toolbar Record control while recording (live timer and Stop).
        case recordingLive

        /// Every shot, in capture order.
        static let all: [Shot] = [.section(.findings), .findingSelected, .caveats, .section(.callTree), .sectionCaveats(.callTree), .section(.hangs), .sectionCaveats(.hangs), .history, .scopeChip, .scopePopover, .timelineDrag, .timelineScoped, .emptyState]
            + SettingsTab.allCases.map(Shot.settings) + [.recordPopover, .recordPopoverEmpty, .recordingLive]

        /// The PNG name stem; `--snapshot-only` matches it or its group (`settings` matches `settings-modules`).
        var name: String {
            switch self {
            case .section(let section): section.rawValue
            case .caveats: "findings-caveats"
            case .sectionCaveats(let section): "\(section.rawValue)-caveats"
            case .findingSelected: "findings-selected"
            case .emptyState: "empty"
            case .history: "history"
            case .settings(let tab): "settings-\(tab.rawValue)"
            case .scopeChip: "scope-chip"
            case .scopePopover: "scope-popover"
            case .timelineDrag: "timeline-drag"
            case .timelineScoped: "timeline-scoped"
            case .recordPopover: "record-popover"
            case .recordPopoverEmpty: "record-popover-empty"
            case .recordingLive: "record-live"
            }
        }
    }

    /// True for the whole run when launched with `--snapshot`, so views can work around capture limits:
    /// the Liquid Glass sidebar of `NavigationSplitView` is composited outside the app and captures blank,
    /// so `ContentView` lays the sidebar out inline instead (see `ContentView.workspace`).
    static let isActive = SnapshotRequest(arguments: ProcessInfo.processInfo.arguments) != nil

    /// The Caveat chip whose popover opens as soon as it appears, during the `caveats` shot.
    @MainActor static var presentedCaveat: String?

    /// The axis fractions the timeline shows as an in-progress drag selection, during the `timelineDrag` shot.
    @MainActor static var presentedTimelineDrag: ClosedRange<Double>?

    @MainActor
    static func runIfRequested(model: WorkspaceModel, openSettings: @escaping @MainActor () -> Void) async {
        guard let request = SnapshotRequest(arguments: ProcessInfo.processInfo.arguments) else { return }
        let dir = URL(fileURLWithPath: request.directory, isDirectory: true)
        try? FileManager.default.createDirectory(at: dir, withIntermediateDirectories: true)
        try? await Task.sleep(for: .seconds(1))
        guard let window = NSApp.windows.first(where: { $0.isVisible && $0.canBecomeMain }) else {
            fail("no window among \(NSApp.windows.map(\.title))")
            NSApp.terminate(nil)
            return
        }
        window.setFrame(NSRect(x: 80, y: 80, width: 1360, height: 860), display: true)
        let opened = (trace: model.trace, record: model.openRecord)

        for appearance in request.appearances {
            NSApp.appearance = NSAppearance(named: appearance == .dark ? .darkAqua : .aqua)
            for shot in Shot.all where request.includes(shot.name) {
                let target = await prepare(shot, model: model, opened: opened, mainWindow: window, openSettings: openSettings)
                try? await Task.sleep(for: .seconds(2))
                if case .caveats = shot, let popover = NSApp.windows.first(where: { $0.isVisible && $0.className.contains("Popover") }) {
                    capture(popover, to: dir.appendingPathComponent(request.fileName(for: "caveat-popover", appearance: appearance)))
                }
                presentedCaveat = nil
                presentedTimelineDrag = nil
                if let target {
                    capture(target, to: dir.appendingPathComponent(request.fileName(for: shot.name, appearance: appearance)))
                } else {
                    fail("\(shot.name): nothing to capture")
                }
            }
        }
        NSApp.terminate(nil)
    }

    /// Puts the app in the state for `shot` and returns the window to capture.
    @MainActor
    private static func prepare(_ shot: Shot, model: WorkspaceModel, opened: (trace: AnalyzedTrace?, record: TraceResultRecord?),
                                mainWindow: NSWindow, openSettings: () -> Void) async -> NSWindow? {
        switch shot {
        case .section(let section):
            settingsWindow?.close()
            popoverWindow.orderOut(nil)
            model.trace = opened.trace
            model.openRecord = opened.record
            model.section = section
            if section == .hangs { model.selectedHangID = model.trace?.hangs.first?.id }
            model.selectedFindingID = opened.trace.flatMap(FindingsPresentation.initialSelection)
            mainWindow.makeKeyAndOrderFront(nil)
            return mainWindow
        case .findingSelected:
            settingsWindow?.close()
            model.trace = opened.trace
            model.openRecord = opened.record
            model.section = .findings
            model.selectedFindingID = opened.trace?.findings.dropFirst().first?.id
            mainWindow.makeKeyAndOrderFront(nil)
            return mainWindow
        case .history:
            settingsWindow?.close()
            if !model.results.contains(where: \.scope.hasTimeWindow), let hang = opened.trace?.hangs.first {
                model.trace = opened.trace
                model.openRecord = opened.record
                await model.scope(toHang: hang)
            }
            model.section = .findings
            mainWindow.makeKeyAndOrderFront(nil)
            return mainWindow
        case .caveats:
            settingsWindow?.close()
            model.trace = opened.trace.map { trace in
                var trace = trace
                trace.banners = syntheticCaveats
                return trace
            }
            model.openRecord = opened.record
            model.section = .findings
            presentedCaveat = "Unsymbolicated"
            mainWindow.makeKeyAndOrderFront(nil)
            return mainWindow
        case .sectionCaveats(let section):
            settingsWindow?.close()
            model.trace = opened.trace.map { trace in
                var trace = trace
                trace.banners = syntheticCaveats
                return trace
            }
            model.openRecord = opened.record
            model.section = section
            if section == .hangs { model.selectedHangID = model.trace?.hangs.first?.id }
            mainWindow.makeKeyAndOrderFront(nil)
            return mainWindow
        case .scopeChip:
            settingsWindow?.close()
            // Show the chip as a scoped Result would (5.2–9.0s) without running a second analysis.
            model.trace = opened.trace.map { trace in
                var scoped = trace
                scoped.scope.timeStartNs = 5_200_000_000
                scoped.scope.timeEndNs = 9_000_000_000
                return scoped
            }
            model.openRecord = opened.record
            model.section = .findings
            mainWindow.makeKeyAndOrderFront(nil)
            return mainWindow
        case .scopePopover:
            settingsWindow?.close()
            guard let trace = model.trace else { return nil }
            // Popovers aren't part of the window, so host the popover's content in its own window.
            let host = NSHostingView(rootView: ScopePopover(model: model, trace: trace)
                .background(Color(nsColor: .windowBackgroundColor)))
            host.frame.size = host.fittingSize
            popoverWindow.contentView = host
            popoverWindow.setContentSize(host.fittingSize)
            popoverWindow.orderFront(nil)
            return popoverWindow
        case .timelineDrag:
            settingsWindow?.close()
            popoverWindow.orderOut(nil)
            // Re-create the Findings page so the strip picks up the simulated selection on appear.
            model.trace = nil
            try? await Task.sleep(for: .milliseconds(200))
            presentedTimelineDrag = 0.2...0.35
            model.trace = opened.trace
            model.openRecord = opened.record
            model.section = .findings
            mainWindow.makeKeyAndOrderFront(nil)
            return mainWindow
        case .timelineScoped:
            settingsWindow?.close()
            popoverWindow.orderOut(nil)
            // What releasing that drag does: the real scoped re-analysis, then the chip shows the range and ×.
            // Re-create the page so the previous shot's simulated selection is gone, as it is after a real release.
            model.trace = nil
            try? await Task.sleep(for: .milliseconds(200))
            model.trace = opened.trace
            model.openRecord = opened.record
            model.section = .findings
            if let trace = opened.trace {
                let window = TimelinePresentation.timeline(for: trace).selection(fromFraction: 0.2, toFraction: 0.35).window
                if let window { await model.scope(toTimeWindow: window.lowerBound, window.upperBound) }
            }
            mainWindow.makeKeyAndOrderFront(nil)
            return mainWindow
        case .emptyState:
            popoverWindow.orderOut(nil)
            settingsWindow?.close()
            model.trace = nil
            model.openRecord = nil
            mainWindow.makeKeyAndOrderFront(nil)
            return mainWindow
        case .settings(let tab):
            popoverWindow.orderOut(nil)
            model.settingsTab = tab
            openSettings()
            try? await Task.sleep(for: .milliseconds(500))
            return settingsWindow
        case .recordPopover, .recordPopoverEmpty:
            settingsWindow?.close()
            // A recorder of its own, so the synthetic Targets never reach the real Record button.
            let recorder = RecordingModel(paths: model.paths, workspace: model)
            recorder.discovery = shot.name == Shot.recordPopover.name ? syntheticDiscovery : syntheticDiscoveryWithoutBuilds
            recorder.selectedTargetID = recorder.discovery.targets.first?.buildID
            recorder.label = shot.name == Shot.recordPopover.name ? "Checkout Flow" : ""
            return host(RecordPopover(recorder: recorder, dismiss: {}, discoversOnAppear: false))
        case .recordingLive:
            settingsWindow?.close()
            guard let recording = syntheticRecording else { return nil }
            return host(LiveRecordingButton(recording: recording, stop: {}).padding(Spacing.l))
        }
    }

    /// Keeps the offscreen host window of the last hosted shot alive until it is captured.
    @MainActor private static var hostWindow: NSWindow?

    /// Lays `view` out at its natural size in a window of its own, on the window background, for capture.
    @MainActor
    private static func host(_ view: some View) -> NSWindow {
        hostWindow?.close()
        let hosting = NSHostingView(rootView: view.background(Color(nsColor: .windowBackgroundColor)))
        hosting.setFrameSize(hosting.fittingSize)
        let window = NSWindow(contentRect: NSRect(origin: NSPoint(x: 120, y: 120), size: hosting.fittingSize),
                              styleMask: [.borderless], backing: .buffered, defer: false)
        window.isReleasedWhenClosed = false
        window.contentView = hosting
        window.orderFront(nil)
        hostWindow = window
        return window
    }

    private static let syntheticSimulator = RecordingDestination(udid: "SNAPSHOT-SIM", name: "iPhone 17 Pro", osVersion: "iOS 27.2",
                                                                 kind: .simulator, state: .booted)

    private static var syntheticDiscovery: DiscoveryResult {
        let build = DiscoveredBuild(appPath: "/DerivedData/HitchyCart/Build/Products/Debug-iphonesimulator/HitchyCart.app",
                                    bundleID: "com.example.HitchyCart", displayName: "HitchyCart", executableName: "HitchyCart",
                                    platform: .iphonesimulator, configuration: "Debug", modifiedAt: Date().addingTimeInterval(-600),
                                    dsymPath: "/DerivedData/HitchyCart/Build/Products/Debug-iphonesimulator/HitchyCart.app.dSYM")
        let target = RecordTarget(buildID: "sim-hitchycart-iphone17pro", destination: syntheticSimulator, build: build, runningPID: 4242)
        return DiscoveryResult(destinations: [syntheticSimulator], builds: [build], targets: [target])
    }

    private static var syntheticDiscoveryWithoutBuilds: DiscoveryResult {
        DiscoveryResult(destinations: [syntheticSimulator])
    }

    /// A live recording started 83 s ago. `ActiveRecording` has no public initializer, so it is decoded
    /// the way the app reads `active-recording.json`.
    private static var syntheticRecording: ActiveRecording? {
        let json: [String: Any] = [
            "sessionID": "snapshot", "pid": 4242, "tracePath": "/tmp/snapshot.trace", "logPath": "/tmp/snapshot.log",
            "label": "Checkout Flow", "buildID": "sim-hitchycart-iphone17pro", "destinationUDID": "SNAPSHOT-SIM",
            "destinationName": "iPhone 17 Pro", "isSimulator": true, "appPath": "/tmp/HitchyCart.app",
            "bundleID": "com.example.HitchyCart", "preset": RecordingPreset.cpuAndHangs.rawValue,
            "instruments": ["Time Profiler", "Hangs"], "notes": [],
            "startedAt": Date().addingTimeInterval(-83).timeIntervalSinceReferenceDate,
        ]
        guard let data = try? JSONSerialization.data(withJSONObject: json) else { return nil }
        return try? JSONDecoder().decode(ActiveRecording.self, from: data)
    }

    /// One Caveat of every kind, worded as the analysis writes them.
    private static let syntheticCaveats: [AnalysisBanner] = [
        AnalysisBanner(kind: .unsymbolicated, message: "38% of app frames are unsymbolicated (HitchyCart). Attach a matching dSYM to see function names."),
        AnalysisBanner(kind: .missingTrack, message: "No Time Profiler track: hangs are listed but without call stacks or CPU hotspots."),
        AnalysisBanner(kind: .unsupportedTemplate, message: "This trace has no Time Profiler or Hangs data, which TraceLens v1 analyzes. The raw table of contents is shown instead."),
        AnalysisBanner(kind: .info, message: "Not analyzed yet: SwiftUI."),
        AnalysisBanner(kind: .info, message: "Recorded on a simulator: timings run on Mac hardware and Animation Hitches are unavailable. Confirm on a device before shipping."),
    ]

    @MainActor
    private static let popoverWindow: NSWindow = {
        let window = NSWindow(contentRect: NSRect(x: 120, y: 120, width: 380, height: 200),
                              styleMask: [.borderless], backing: .buffered, defer: false)
        window.isReleasedWhenClosed = false
        return window
    }()

    @MainActor
    private static var settingsWindow: NSWindow? {
        NSApp.windows.first { $0.isVisible && $0.identifier?.rawValue.contains("Settings") == true }
    }

    /// Renders the whole window frame (titlebar and toolbar included) to PNG.
    @MainActor
    private static func capture(_ window: NSWindow, to url: URL) {
        guard let view = window.contentView?.superview ?? window.contentView,
              let rep = view.bitmapImageRepForCachingDisplay(in: view.bounds) else { return }
        view.cacheDisplay(in: view.bounds, to: rep)
        do { try rep.representation(using: .png, properties: [:])?.write(to: url) } catch {
            fail("\(error)")
        }
    }

    private static func fail(_ message: String) {
        FileHandle.standardError.write(Data("snapshot: \(message)\n".utf8))
    }
}
#endif
