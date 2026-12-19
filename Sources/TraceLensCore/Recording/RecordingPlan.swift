import Foundation

/// Which pillars a session records.
public enum RecordingPreset: String, Sendable, Codable, Hashable, CaseIterable, Identifiable {
    case allPillars = "all"
    case cpuAndHangs = "cpu-hangs"
    case swiftUIFocus = "swiftui"
    case concurrencyFocus = "concurrency"

    public var id: String { rawValue }

    public var displayName: String {
        switch self {
        case .allPillars: "All 4 Pillars"
        case .cpuAndHangs: "CPU & Hangs"
        case .swiftUIFocus: "SwiftUI Focus"
        case .concurrencyFocus: "Concurrency Focus"
        }
    }
}

/// The template and instruments for one `xctrace record` call, checked against the
/// instruments the installed Xcode actually has.
public struct RecordingPlan: Sendable, Codable, Hashable {
    public var template: String
    public var instruments: [String]
    /// Why an instrument was left out, for the UI and CLI to show.
    public var notes: [String]

    /// Instrument names as of Xcode 27. The doc's "Animation Hitches" and
    /// "Swift Concurrency" are template names; the instruments are "Hitches",
    /// "Swift Tasks" and "Swift Actors".
    public enum Instrument {
        public static let hangs = "Hangs"
        public static let hitches = "Hitches"
        public static let swiftUI = "SwiftUI"
        public static let swiftTasks = "Swift Tasks"
        public static let swiftActors = "Swift Actors"
        /// Needed for blocked-hang stacks: Time Profiler does not sample waiting threads.
        public static let systemCalls = "System Call Trace"
    }

    public static func make(preset: RecordingPreset, simulator: Bool, available: Set<String>?) -> RecordingPlan {
        typealias I = Instrument
        var wanted: [String]
        switch preset {
        case .allPillars: wanted = [I.hangs, I.hitches, I.systemCalls, I.swiftUI, I.swiftTasks, I.swiftActors]
        case .cpuAndHangs: wanted = [I.hangs, I.hitches, I.systemCalls]
        case .swiftUIFocus: wanted = [I.hangs, I.hitches, I.swiftUI]
        case .concurrencyFocus: wanted = [I.hangs, I.systemCalls, I.swiftTasks, I.swiftActors]
        }
        var notes: [String] = []
        if simulator {
            if wanted.contains(I.hitches) {
                wanted.removeAll { $0 == I.hitches }
                notes.append("Hitches are left out: the Hitches instrument does not run on the simulator.")
            }
            if wanted.contains(I.swiftUI) {
                wanted.removeAll { $0 == I.swiftUI }
                notes.append("SwiftUI is left out: on the simulator it records no data and strips system symbols from Time Profiler. Record on a device for SwiftUI analysis.")
            }
        }
        if let available {
            let missing = wanted.filter { !available.contains($0) }
            if !missing.isEmpty {
                wanted.removeAll { missing.contains($0) }
                notes.append("Not available in this Xcode: \(missing.joined(separator: ", ")).")
            }
        }
        return RecordingPlan(template: "Time Profiler", instruments: wanted, notes: notes)
    }
}
