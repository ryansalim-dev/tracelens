import Foundation

/// What the Record popover shows when discovery found nothing to record: the reason, and a short checklist
/// of what a recordable Target needs, with the steps already met ticked.
public struct EmptyTargetsHint: Sendable, Hashable {
    public struct Step: Sendable, Hashable {
        public var title: String
        public var isDone: Bool
    }

    public var title: String { "Nothing to record yet" }
    /// What to do next, in one sentence.
    public var message: String
    public var steps: [Step]
    /// The first step not yet met, which the popover emphasises.
    public var nextStepIndex: Int? { steps.firstIndex { !$0.isDone } }

    public init(discovery: DiscoveryResult) {
        let hasDestinations = !discovery.destinations.isEmpty
        let hasBuilds = !discovery.builds.isEmpty
        steps = [
            Step(title: "Boot a simulator or connect a device", isDone: hasDestinations),
            Step(title: "Build your app in Xcode", isDone: hasBuilds),
            Step(title: "Match the build to the destination", isDone: !discovery.targets.isEmpty),
        ]
        if !hasDestinations {
            message = "Boot a simulator or connect a device with Developer Mode on, then refresh."
        } else if !hasBuilds {
            message = "Build your app in Xcode first. TraceLens looks for recent builds in DerivedData."
        } else {
            message = "None of the recent builds match a booted simulator or a connected device (simulator builds need a simulator, device builds need a device)."
        }
    }
}

/// The live recording timer in the toolbar.
public enum RecordingClock {
    /// "mm:ss" since `start`, never negative.
    public static func elapsed(from start: Date, to now: Date) -> String {
        let seconds = max(0, Int(now.timeIntervalSince(start)))
        return String(format: "%02d:%02d", seconds / 60, seconds % 60)
    }
}

/// A choice in the Record popover's Time limit picker.
public struct TimeLimitOption: Sendable, Hashable, Identifiable {
    /// nil means the recording runs until the user presses Stop.
    public var seconds: Int?
    public var label: String

    public var id: Int { seconds ?? 0 }

    public static let all: [TimeLimitOption] = [TimeLimitOption(seconds: nil, label: "None (stop manually)")]
        + [15, 30, 60, 120].map { (seconds: Int) in TimeLimitOption(seconds: seconds, label: "\(seconds) s") }
}

/// The selected Target as the Record popover shows it: its picker row, a details card, the notes on
/// instruments left out for this preset, and a warning when the destination can't record yet.
public struct TargetCard: Sendable, Hashable {
    public struct Row: Sendable, Hashable {
        public var title: String
        public var value: String
    }

    public var pickerLabel: String
    public var rows: [Row]
    /// When the build was made; the app formats it relative to now.
    public var builtAt: Date
    public var notes: [String]
    public var warning: String?

    public init(target: RecordTarget, preset: RecordingPreset) {
        let destination = target.destination
        pickerLabel = target.summary + (target.runningPID != nil ? " (running)" : "")
        rows = [
            Row(title: "Build id", value: target.buildID),
            Row(title: "App", value: "\(target.build.bundleID) · \(target.build.configuration)"),
            Row(title: "Destination", value: destination.displayName + (destination.isSimulator ? " · Simulator" : "")),
            Row(title: "dSYM", value: target.build.dsymPath.map { URL(fileURLWithPath: $0).lastPathComponent + " (linked automatically)" }
                ?? "none found next to the app"),
        ]
        builtAt = target.build.modifiedAt
        notes = RecordingPlan.make(preset: preset, simulator: destination.isSimulator, available: nil).notes
        if destination.developerModeEnabled == false {
            warning = "Developer Mode is off on this device."
        } else if destination.state == .offline {
            warning = "This device is offline. Connect and unlock it."
        } else {
            warning = nil
        }
    }
}
