import Foundation

/// Where a rule looks for matching frames.
public enum RuleThreadScope: Sendable, Hashable {
    case mainThread
    case anyThread
}

/// A deterministic stack-pattern rule (Time Profiler + Hangs pillars).
public struct StackRule: Sendable, Hashable {
    public var id: String
    public var pillar: AnalysisPillar
    public var scope: RuleThreadScope
    public var title: String
    public var explanation: String
    public var recommendation: String
    /// Substrings matched against system / 3rd-party frame symbols.
    public var symbolPatterns: [String]
    /// Substrings matched against app frame symbols. Used when system frames are
    /// unsymbolicated (simulator traces) and for app-side wrappers such as Codable witnesses.
    public var appSymbolPatterns: [String]
    /// Substrings matched against blocking system calls seen during blocked hangs.
    public var syscallPatterns: [String]
    /// Matched frames count toward the rule only on their self time (for runtime hot spots like
    /// retain/release that appear everywhere).
    public var selfTimeOnly: Bool
    /// Extra search terms that help an agent find the call site.
    public var extraSearchTerms: [String]
    /// Noise floor: a finding needs at least this many ms and this share of the thread's time,
    /// unless it is linked to a hang.
    public var minimumMs: Double
    public var minimumShare: Double

    public init(id: String, pillar: AnalysisPillar = .timeProfiler, scope: RuleThreadScope, title: String,
                explanation: String, recommendation: String, symbolPatterns: [String], appSymbolPatterns: [String] = [],
                syscallPatterns: [String] = [], selfTimeOnly: Bool = false, extraSearchTerms: [String] = [],
                minimumMs: Double = 20, minimumShare: Double = 0) {
        self.id = id
        self.pillar = pillar
        self.scope = scope
        self.title = title
        self.explanation = explanation
        self.recommendation = recommendation
        self.symbolPatterns = symbolPatterns
        self.appSymbolPatterns = appSymbolPatterns
        self.syscallPatterns = syscallPatterns
        self.selfTimeOnly = selfTimeOnly
        self.extraSearchTerms = extraSearchTerms
        self.minimumMs = minimumMs
        self.minimumShare = minimumShare
    }

    func matches(_ node: CallTreeNode) -> Bool {
        switch node.tier {
        case .app:
            return appSymbolPatterns.contains { node.symbolName.contains($0) }
        case .system, .thirdParty:
            return symbolPatterns.contains { node.symbolName.contains($0) }
        case .unsymbolicated:
            return false
        }
    }
}

public enum RuleCatalog {
    public static let all: [StackRule] = mainThread + locks + ui + memory

    public static func rule(_ id: String) -> StackRule? { all.first { $0.id == id } }

    // MARK: MT-*

    public static let mainThread: [StackRule] = [
        StackRule(
            id: "MT-JSON-DECODE", scope: .mainThread,
            title: "Synchronous JSON decoding on the main thread",
            explanation: "JSON (or property list) decoding ran on the main thread. While it runs the UI cannot respond to touches or draw frames, so large payloads show up as hangs or dropped frames.",
            recommendation: "Decode off the main actor (for example in a background actor, a detached task, or the networking layer) and hand only the decoded model to the UI. Consider decoding lazily or paging large payloads.",
            symbolPatterns: ["JSONDecoder", "JSONSerialization", "PropertyListDecoder", "PropertyListSerialization", "SwiftProtobuf", "__JSONDecoder", "JSONScanner", "_JSONUnkeyedDecodingContainer", "JSONMap"],
            appSymbolPatterns: ["Decodable.init(from:)", "JSONDecoder", "decode(_:from:)"],
            extraSearchTerms: ["JSONDecoder"]
        ),
        StackRule(
            id: "MT-SYNC-IO", scope: .mainThread,
            title: "Synchronous file I/O on the main thread",
            explanation: "File system or database work ran synchronously on the main thread. Disk latency is unpredictable, so even small reads and writes can stall the UI.",
            recommendation: "Move reads, writes and database queries to a background actor or queue and update the UI when they finish. Avoid UserDefaults.synchronize() entirely.",
            symbolPatterns: ["Data.write(to:", "Data(contentsOf:", "Data.init(contentsOf:", "NSData dataWithContentsOf", "writeToURL:options:error:", "FileManager", "NSFileManager", "sqlite3_step", "sqlite3_exec", "sqlite3_prepare", "UserDefaults.synchronize", "-[NSUserDefaults synchronize]", "CFPreferencesAppSynchronize", "_CFPreferences", "fsync", "__open", "__pread", "__pwrite", "fcntl", "rename", "NSFileCoordinator"],
            appSymbolPatterns: ["write(to:options:)", "init(contentsOf:"],
            syscallPatterns: ["open", "read", "write", "pread", "pwrite", "fsync", "fcntl", "rename", "getattrlist", "stat", "unlink", "close"],
            extraSearchTerms: ["contentsOf", "write(to"]
        ),
        StackRule(
            id: "MT-IMAGE-DECODE", scope: .mainThread,
            title: "Image decoding or resizing on the main thread",
            explanation: "Images were decoded, drawn or resized on the main thread. Decoding large images is CPU heavy and blocks rendering.",
            recommendation: "Decode and downsample images in the background (ImageIO thumbnails, UIImage.preparingForDisplay / byPreparingThumbnail) and cache the result.",
            symbolPatterns: ["CGImageSource", "ImageIO", "CGContextDrawImage", "UIGraphicsImageRenderer", "-[UIImage drawInRect:", "VTDecompress", "AppleJPEG", "PNGReadPlugin", "_cg_jpeg", "WebP"],
            appSymbolPatterns: ["UIImage(data:", "UIImage(contentsOfFile:"]
        ),
        StackRule(
            id: "MT-REGEX-HEAVY", scope: .mainThread,
            title: "Regular expression work on the main thread",
            explanation: "Regular expressions or data detectors were compiled or evaluated on the main thread. Compiling a pattern is expensive, and doing it repeatedly in a loop multiplies the cost.",
            recommendation: "Compile each pattern once and reuse it, prefer simpler string checks where possible, and move bulk matching off the main thread.",
            symbolPatterns: ["NSRegularExpression", "NSDataDetector", "_Regex", "Regex<", "uregex_", "icu::RegexMatcher", "icu::RegexCompile", "icu::RegexPattern"],
            appSymbolPatterns: ["NSRegularExpression", "Regex"],
            extraSearchTerms: ["NSRegularExpression", "Regex"]
        ),
        StackRule(
            id: "MT-SYNC-NETWORK", scope: .mainThread,
            title: "Synchronous networking or DNS on the main thread",
            explanation: "A network request or DNS lookup was performed synchronously on the main thread. Network latency can be seconds long, which freezes the app.",
            recommendation: "Use async URLSession APIs and never block the main thread waiting for a response.",
            symbolPatterns: ["getaddrinfo", "CFHostStartInfoResolution", "NSURLConnection sendSynchronousRequest", "Data(contentsOf: URL", "dataWithContentsOfURL", "nw_connection"],
            syscallPatterns: ["connect", "recvfrom", "sendto"]
        ),
    ]

    // MARK: LOCK-*

    public static let locks: [StackRule] = [
        StackRule(
            id: "LOCK-MAIN-SEMAPHORE", scope: .mainThread,
            title: "Main thread blocked on a semaphore",
            explanation: "The main thread waited on a DispatchSemaphore. It sat idle until another thread signalled, so the UI was frozen for the whole wait.",
            recommendation: "Remove the semaphore and make the call asynchronous (async/await or a completion handler). Never wait on the main thread for background work.",
            symbolPatterns: ["dispatch_semaphore_wait", "_dispatch_semaphore_wait_slow", "DispatchSemaphore.wait", "semaphore_wait_trap"],
            appSymbolPatterns: ["DispatchSemaphore.wait"],
            syscallPatterns: ["semaphore_wait_trap", "semaphore_timedwait_trap"],
            extraSearchTerms: ["DispatchSemaphore", "semaphore.wait"]
        ),
        StackRule(
            id: "LOCK-MAIN-QUEUE-SYNC", scope: .mainThread,
            title: "Main thread blocked in DispatchQueue.sync",
            explanation: "The main thread called sync on another queue and waited for it to drain. If that queue is busy the UI stalls for as long as the queue takes.",
            recommendation: "Replace queue.sync from the main thread with async work, an actor, or a lock with a very short critical section.",
            symbolPatterns: ["_dispatch_sync_f_slow", "__DISPATCH_WAIT_FOR_QUEUE__", "_dispatch_sync_wait", "dispatch_sync", "_dispatch_lane_barrier_sync"],
            syscallPatterns: ["__ulock_wait", "ulock_wait"],
            extraSearchTerms: [".sync {"]
        ),
        StackRule(
            id: "LOCK-MUTEX-CONTENTION", scope: .anyThread,
            title: "Lock contention",
            explanation: "Threads spent time waiting in lock slow paths, which means locks were contended and threads serialized behind each other.",
            recommendation: "Shorten critical sections, avoid holding locks across I/O or callbacks, or move the shared state into an actor.",
            symbolPatterns: ["os_unfair_lock_lock_slow", "_os_unfair_lock_lock_slow", "pthread_mutex_firstfit_lock_slow", "_pthread_mutex_firstfit_lock_wait", "__psynch_mutexwait", "-[NSRecursiveLock lock]", "-[NSLock lock]"],
            syscallPatterns: ["__psynch_mutexwait", "psynch_mutexwait", "__ulock_wait2", "sys_ulock_wait"]
        ),
    ]

    // MARK: UI-*

    public static let ui: [StackRule] = [
        StackRule(
            id: "UI-AUTOLAYOUT-THRASH", scope: .mainThread,
            title: "Auto Layout thrashing",
            explanation: "A lot of main-thread time went to the Auto Layout engine solving constraints, often from repeated layout passes or self-sizing cells.",
            recommendation: "Reduce constraint churn: avoid changing constraints in layoutSubviews, cache cell heights, and batch updates.",
            symbolPatterns: ["NSISEngine", "_UIViewLayoutEngine", "systemLayoutSizeFittingSize", "systemLayoutSizeFitting", "-[UIView(AdditionalLayoutSupport) updateConstraintsIfNeeded]", "_engineHostingView"],
            minimumMs: 100, minimumShare: 0.05
        ),
        StackRule(
            id: "UI-TEXT-MEASUREMENT", scope: .mainThread,
            title: "Expensive text measurement",
            explanation: "Text layout and measurement (attributed string sizing, Core Text framesetting) dominated main-thread time.",
            recommendation: "Cache measured sizes, avoid measuring the same strings repeatedly, and precompute heights off the main thread with TextKit where possible.",
            symbolPatterns: ["boundingRectWithSize", "boundingRect(with:", "CTFramesetter", "CTLineCreate", "TTypesetter", "-[NSLayoutManager", "NSStringDrawing", "+[UIFont fontWithName:"],
            minimumMs: 100, minimumShare: 0.05
        ),
        StackRule(
            id: "UI-CA-OFFSCREEN", scope: .mainThread,
            title: "Offscreen rendering churn",
            explanation: "Core Animation spent main-thread time rendering layers offscreen (shadows without paths, masks, rasterization).",
            recommendation: "Give shadows an explicit shadowPath, avoid masks on scrolling content, and only rasterize layers whose content does not change.",
            symbolPatterns: ["CA::Layer::render", "CA::OGL::", "CA::Render::Shadow", "CABackingStoreUpdate", "CA::Layer::display_if_needed"],
            minimumMs: 100, minimumShare: 0.05
        ),
    ]

    // MARK: MEM-*

    public static let memory: [StackRule] = [
        StackRule(
            id: "MEM-ARC-TRAFFIC", scope: .anyThread,
            title: "Heavy ARC retain/release traffic",
            explanation: "A large share of CPU time went to reference counting (retain/release). This usually comes from copying class references or existentials in tight loops.",
            recommendation: "Reduce reference churn in hot loops: use structs or unowned references where safe, avoid repeatedly boxing values, and hoist references out of loops.",
            symbolPatterns: ["swift_retain", "swift_release", "objc_retain", "objc_release", "swift_bridgeObjectRetain", "swift_bridgeObjectRelease", "swift_unknownObjectRetain", "swift_unknownObjectRelease"],
            selfTimeOnly: true
        ),
        StackRule(
            id: "MEM-ALLOC-SPIKE", scope: .anyThread,
            title: "Allocation-heavy hot path",
            explanation: "A large share of CPU time went to allocating and freeing memory, typically from creating many short-lived objects or growing arrays inside loops.",
            recommendation: "Reserve capacity up front, reuse buffers, and avoid creating temporary objects or strings inside hot loops.",
            symbolPatterns: ["malloc", "_malloc_zone_malloc", "swift_allocObject", "swift_slowAlloc", "_xzm_", "nanov2_", "szone_malloc", "free_tiny", "_free", "_ContiguousArrayBuffer", "Array._copyToNewBuffer", "_ArrayBuffer._consumeAndCreateNew"],
            selfTimeOnly: true
        ),
        StackRule(
            id: "MEM-EXISTENTIAL-BOX", scope: .anyThread,
            title: "Existential boxing in a hot path",
            explanation: "Values were boxed into heap-allocated existential containers (any Protocol) repeatedly.",
            recommendation: "Use generics or concrete types in hot paths instead of `any` existentials.",
            symbolPatterns: ["swift_allocBox", "__swift_allocate_boxed_opaque_existential", "swift_dynamicCast"],
            selfTimeOnly: true
        ),
        StackRule(
            id: "MEM-OBJC-DISPATCH", scope: .anyThread,
            title: "Objective-C dispatch and bridging overhead",
            explanation: "A large share of CPU time went to Objective-C message sending or Swift/Objective-C bridging.",
            recommendation: "Avoid bridging Swift collections and strings to Foundation types inside loops; keep hot code in pure Swift types.",
            symbolPatterns: ["objc_msgSend", "_bridgeToObjectiveC", "_conditionallyBridgeFromObjectiveC", "_unconditionallyBridgeFromObjectiveC", "swift_dynamicCastObjCClass"],
            selfTimeOnly: true
        ),
    ]
}
