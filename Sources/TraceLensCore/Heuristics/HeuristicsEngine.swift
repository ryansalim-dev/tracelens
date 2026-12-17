import Foundation

/// Per-hang evidence gathered by the orchestrator before running heuristics.
public struct HangEvidence: Sendable {
    public var row: TriageReport.Hang
    /// Unflattened, classified main-thread time profile for the hang window (busy hangs).
    public var profile: CallTreeNode?
    /// Classified main-thread system-call profile for the hang window (blocked hangs).
    public var systemCallProfile: CallTreeNode?

    public init(row: TriageReport.Hang, profile: CallTreeNode?, systemCallProfile: CallTreeNode?) {
        self.row = row
        self.profile = profile
        self.systemCallProfile = systemCallProfile
    }
}

public struct HeuristicsInput: Sendable {
    /// Classified process call tree (root = process, children = threads).
    public var processTree: CallTreeNode?
    public var hangEvidence: [HangEvidence]
    public var metrics: TraceMetrics
    public var label: String

    public init(processTree: CallTreeNode?, hangEvidence: [HangEvidence], metrics: TraceMetrics, label: String) {
        self.processTree = processTree
        self.hangEvidence = hangEvidence
        self.metrics = metrics
        self.label = label
    }
}

public struct HeuristicsOutput: Sendable {
    public var findings: [RankedFinding]
    public var hangs: [HangIncident]
    public var hotspots: [Hotspot]
}

/// Deterministic rules over the Time Profiler and Hangs pillars.
public struct HeuristicsEngine: Sendable {
    public var rules: [StackRule]
    /// Minimum main-thread time (ms) for a main-thread finding.
    public var mainThreadNoiseFloorMs: Double = 20
    /// Minimum share of hang time a match needs to be linked to that hang.
    public var hangLinkShare: Double = 0.2

    public init(rules: [StackRule] = RuleCatalog.all) {
        self.rules = rules
    }

    // MARK: - Matching

    struct Match {
        var rule: StackRule
        var node: CallTreeNode
        var ancestors: [CallTreeNode]
        var attributedMs: Double
        var trigger: CallTreeNode?
    }

    /// Finds frames matching `rule` under `root`. Inclusive rules stop descending at the first
    /// match so nested matches are not double counted.
    func matches(of rule: StackRule, in root: CallTreeNode) -> [Match] {
        var results: [Match] = []
        var path: [CallTreeNode] = []
        func recurse(_ node: CallTreeNode) {
            if path.count >= 2, rule.matches(node) {
                let attributed = rule.selfTimeOnly ? node.selfTimeMs : node.totalTimeMs
                if attributed > 0 {
                    results.append(Match(rule: rule, node: node, ancestors: path, attributedMs: attributed,
                                         trigger: Self.triggerFrame(ancestors: path, rule: rule)))
                }
                if !rule.selfTimeOnly { return }
            }
            path.append(node)
            for child in node.children { recurse(child) }
            path.removeLast()
        }
        recurse(root)
        return results
    }

    /// The deepest meaningful app frame above a match: skips compiler-generated Codable and
    /// witness frames and frames the rule itself matches.
    static func triggerFrame(ancestors: [CallTreeNode], rule: StackRule?) -> CallTreeNode? {
        for frame in ancestors.reversed() where frame.tier == .app {
            if let rule, rule.appSymbolPatterns.contains(where: { frame.symbolName.contains($0) }) { continue }
            if isCompilerGenerated(frame.symbolName) { continue }
            return frame.leaf
        }
        return nil
    }

    static func isCompilerGenerated(_ symbol: String) -> Bool {
        let key = SymbolNormalizer.key(for: symbol)
        let markers = ["init(from:)", "encode(to:)", "protocol witness for", "CodingKeys", "value witness",
                       "type metadata", "outlined ", "$main()", "main", "thunk"]
        if key == "main" { return true }
        return markers.contains { key.contains($0) && $0 != "main" } || key.hasSuffix(".$main()")
    }

    static func syscallMatches(_ rule: StackRule, _ call: String) -> Bool {
        var name = call
        while name.hasPrefix("_") { name.removeFirst() }
        if name.hasSuffix("_nocancel") { name.removeLast("_nocancel".count) }
        if let paren = name.firstIndex(of: "(") { name = String(name[..<paren]) }
        return rule.syscallPatterns.contains { pattern in
            var p = pattern
            while p.hasPrefix("_") { p.removeFirst() }
            return name == p || name.hasPrefix(p + "_trap") || name == p + "_trap"
        }
    }

    // MARK: - Run

    public func run(_ input: HeuristicsInput) -> HeuristicsOutput {
        var groups: [String: FindingGroup] = [:]
        let mainThread = input.processTree?.mainThreadNode
        let mainMs = mainThread?.totalTimeMs ?? 0
        let totalMs = input.processTree?.totalTimeMs ?? 0

        // 1. Main-thread rules on the whole-trace main thread profile.
        if let mainThread {
            for rule in rules where rule.scope == .mainThread {
                for match in matches(of: rule, in: mainThread) {
                    let key = Self.groupKey(rule: rule.id, trigger: match.trigger)
                    groups[key, default: FindingGroup(rule: rule, trigger: match.trigger, onMainThread: true)].add(match)
                }
            }
        }

        // 2. Process-wide rules (locks, memory/runtime): one group per rule, trigger = top app caller.
        if let process = input.processTree {
            for rule in rules where rule.scope == .anyThread {
                var group = FindingGroup(rule: rule, trigger: nil, onMainThread: false)
                for thread in process.children {
                    for match in matches(of: rule, in: thread) { group.add(match) }
                }
                guard group.totalMs > 0 else { continue }
                group.trigger = group.topTrigger
                let share = totalMs > 0 ? group.totalMs / totalMs : 0
                let minimumShare: Double = rule.id == "MEM-ARC-TRAFFIC" ? 0.08 : (rule.selfTimeOnly ? 0.10 : 0.02)
                if share >= minimumShare && group.totalMs >= 50 {
                    groups["\(rule.id)|*"] = group
                }
            }
        }

        // 3. Hangs: classify, link to findings or create hang findings.
        var hangs: [HangIncident] = []
        for (index, evidence) in input.hangEvidence.enumerated() {
            let row = evidence.row
            let incidentID = "hang-\(index + 1)"
            let cpu = row.mainThreadAvgCPUPercent
            let kind: HangKind = cpu.map { $0 >= 60 ? .busy : ($0 <= 30 ? .blocked : .mixed) } ?? .busy
            var categories: [String] = []
            var trigger: CallTreeNode?
            var heaviest: [CallTreeNode] = []

            if let profile = evidence.profile, let thread = profile.mainThreadNode ?? profile.children.first {
                heaviest = Self.prunedHeaviestStack(thread)
                trigger = Self.dominantAppFrame(in: thread)
                var linked = false
                for rule in rules where rule.scope == .mainThread {
                    let ms = matches(of: rule, in: thread)
                    let byTrigger = Dictionary(grouping: ms, by: { Self.groupKey(rule: rule.id, trigger: $0.trigger) })
                    for (key, list) in byTrigger {
                        let sum = list.reduce(0) { $0 + $1.attributedMs }
                        guard sum >= row.durationMs * hangLinkShare else { continue }
                        categories.append(rule.id)
                        if groups[key] == nil, let first = list.first {
                            var group = FindingGroup(rule: rule, trigger: first.trigger, onMainThread: true)
                            list.forEach { group.add($0) }
                            groups[key] = group
                        }
                        groups[key]?.link(incidentID, durationMs: row.durationMs, hangType: row.hangType)
                        linked = true
                    }
                }
                if !linked, kind != .blocked {
                    let key = Self.groupKey(rule: "HANG-BUSY-MAIN", trigger: trigger)
                    var group = groups[key] ?? FindingGroup(rule: Self.busyHangRule, trigger: trigger, onMainThread: true)
                    if group.matches.isEmpty, let thread = profile.mainThreadNode ?? profile.children.first {
                        group.representativeStacks.append(Self.prunedHeaviestStack(thread))
                    }
                    group.link(incidentID, durationMs: row.durationMs, hangType: row.hangType)
                    group.extraMs += row.durationMs
                    groups[key] = group
                    categories.append("HANG-BUSY-MAIN")
                }
            }

            if kind != .busy, let topCall = row.systemCalls.first, topCall.totalMs >= row.durationMs * 0.3 {
                var blockedStack: [CallTreeNode] = []
                if let sys = evidence.systemCallProfile, let thread = sys.mainThreadNode ?? sys.children.first {
                    blockedStack = Self.stack(to: topCall.name, in: thread)
                    trigger = Self.triggerFrame(ancestors: blockedStack, rule: nil) ?? trigger
                    if heaviest.isEmpty { heaviest = Self.prune(blockedStack) }
                }
                let idleInRunLoop = blockedStack.contains { $0.symbolName.contains("__CFRunLoopServiceMachPort") }
                    || (blockedStack.isEmpty && topCall.name.hasPrefix("mach_msg"))
                let caCommitWait = blockedStack.contains { $0.symbolName.contains("wait_for_synchronize") || $0.symbolName.contains("CA::Context::commit_transaction") }
                let waitingIn = blockedStack.reversed().first {
                    $0.tier != .unsymbolicated && $0.moduleName != "libsystem_kernel.dylib" && !$0.symbolName.hasPrefix(topCall.name)
                }
                let rule = rules.first { Self.syscallMatches($0, topCall.name) }
                    ?? (idleInRunLoop ? Self.idleRunLoopHangRule : (caCommitWait ? Self.caCommitWaitRule : Self.blockedHangRule))
                let key = Self.groupKey(rule: rule.id, trigger: trigger)
                var group = groups[key] ?? FindingGroup(rule: rule, trigger: trigger, onMainThread: true)
                if !blockedStack.isEmpty, group.representativeStacks.count < 3 {
                    group.representativeStacks.append(Self.prune(blockedStack))
                }
                group.blockingCall = topCall.name
                group.waitingIn = waitingIn?.symbolName
                group.extraMs += topCall.totalMs
                group.link(incidentID, durationMs: row.durationMs, hangType: row.hangType)
                groups[key] = group
                categories.append(rule.id)
            }

            let severity = Self.hangSeverity(type: row.hangType, durationMs: row.durationMs)
            hangs.append(HangIncident(
                id: incidentID, startNs: row.startNs, durationMs: row.durationMs, hangType: row.hangType,
                severity: severity, kind: kind, mainThreadCPUPercent: cpu,
                headline: Self.hangHeadline(row: row, kind: kind, trigger: trigger),
                triggerAppFrame: trigger, heaviestStack: heaviest,
                blockingCalls: Array(row.systemCalls.prefix(3)), detectedCategories: Array(Set(categories)).sorted()))
        }

        // 4. App hotspots on the main thread not explained by a finding.
        if let mainThread {
            let covered = Set(groups.values.compactMap { $0.trigger?.rawSymbolKey })
            let floor = max(100, mainMs * 0.05)
            for (key, entry) in Self.appAttributedTime(mainThread) where entry.ms >= floor && !covered.contains(key) {
                var group = FindingGroup(rule: Self.appHotspotRule, trigger: entry.frame, onMainThread: true)
                group.extraMs = entry.ms
                group.representativeStacks = [entry.stack]
                groups["MT-APP-HOTSPOT|\(key)"] = group
            }
        }

        // 5. Build findings.
        var findings: [RankedFinding] = []
        for group in groups.values {
            if group.linkedIncidents.isEmpty {
                let base = group.onMainThread ? mainMs : totalMs
                let floorMs = max(group.onMainThread ? mainThreadNoiseFloorMs : 50, group.rule.minimumMs)
                guard group.impactedMs >= floorMs, base <= 0 || group.totalMs == 0 || group.totalMs / base >= group.rule.minimumShare else { continue }
                // Without an app frame to point at, only report main-thread work that is large.
                if group.onMainThread && group.trigger == nil && group.impactedMs < 250 { continue }
            }
            findings.append(group.makeFinding(mainThreadMs: mainMs, totalMs: totalMs))
        }
        // Keep at most three findings per rule (the heaviest triggers).
        let perRule = Dictionary(grouping: findings, by: \.ruleID).flatMap { _, list in
            list.sorted { $0.impactScore > $1.impactScore }.prefix(3)
        }
        let ranked = perRule.sorted { ($0.impactScore, $0.title) > ($1.impactScore, $1.title) }
        return HeuristicsOutput(findings: ranked, hangs: hangs, hotspots: Self.hotspots(input.processTree))
    }

    static func groupKey(rule: String, trigger: CallTreeNode?) -> String {
        "\(rule)|\(trigger?.rawSymbolKey ?? "-")"
    }

    // MARK: - Synthetic rules

    static let busyHangRule = StackRule(
        id: "HANG-BUSY-MAIN", pillar: .hangsAndHitches, scope: .mainThread,
        title: "Main thread busy during a hang",
        explanation: "The main thread was running on the CPU for most of the hang, so the work itself is too slow to do on the main thread.",
        recommendation: "Profile the trigger frame's callees, then move the heavy part off the main actor or make it incremental.",
        symbolPatterns: [])

    static let blockedHangRule = StackRule(
        id: "HANG-BLOCKED-MAIN", pillar: .hangsAndHitches, scope: .mainThread,
        title: "Main thread blocked waiting during a hang",
        explanation: "The main thread was mostly idle during the hang: it was waiting on something (a lock, I/O, IPC or another thread) instead of running.",
        recommendation: "Find what the main thread waits for and make that call asynchronous.",
        symbolPatterns: [])

    static let idleRunLoopHangRule = StackRule(
        id: "HANG-RUNLOOP-IDLE", pillar: .hangsAndHitches, scope: .mainThread,
        title: "Hang while the main thread sat idle in its run loop",
        explanation: "During this hang the main thread was parked in its run loop waiting for events rather than running code. The UI was most likely waiting on work happening elsewhere: an async task that could not get a thread (for example a starved cooperative pool or a busy actor), an XPC reply, or a long transaction on another thread.",
        recommendation: "Look at what the UI was awaiting at this moment (Swift Concurrency tasks, actors, background queues). Check for blocking calls (sleep, semaphores, synchronous I/O) inside async code that can starve the cooperative thread pool.",
        symbolPatterns: [])

    static let caCommitWaitRule = StackRule(
        id: "UI-CA-COMMIT-WAIT", pillar: .hangsAndHitches, scope: .mainThread,
        title: "Main thread waited on the render server during a Core Animation commit",
        explanation: "The main thread was blocked inside a Core Animation transaction commit, waiting for the render server to synchronize layer backing stores. This happens when very large or many layers need new backing stores (big images, custom drawing, large shadows or masks) or when the render server is saturated.",
        recommendation: "Look for views that redraw large backing stores during this moment: custom draw(_:) code, very large images set on layers, or animated shadows and masks. Simulator rendering uses the Mac GPU, so confirm this on a device before acting.",
        symbolPatterns: [])

    static let appHotspotRule = StackRule(
        id: "MT-APP-HOTSPOT", scope: .mainThread,
        title: "Heavy main-thread work in app code",
        explanation: "This app function (including the system code it calls) used a large share of main-thread time.",
        recommendation: "Check whether this work must happen on the main thread and whether it repeats more often than needed; cache results or move it to a background task.",
        symbolPatterns: [])

    // MARK: - Helpers

    static func hangSeverity(type: String, durationMs: Double) -> IncidentSeverity {
        let lower = type.lowercased()
        if lower.contains("severe") || durationMs >= 2000 { return .critical }
        if lower == "hang" || durationMs >= 500 { return .severe }
        if lower.contains("microhang") || durationMs >= 250 { return .warning }
        return .info
    }

    static func hangHeadline(row: TriageReport.Hang, kind: HangKind, trigger: CallTreeNode?) -> String {
        let ms = Formatting.ms(row.durationMs)
        let where_ = trigger.map { " in \(Formatting.shortSymbol($0.symbolName))" } ?? ""
        switch kind {
        case .busy:
            let cpu = row.mainThreadAvgCPUPercent.map { " (\(Int($0.rounded()))% CPU)" } ?? ""
            return "\(ms) \(row.hangType): main thread busy\(cpu)\(where_)"
        case .blocked, .mixed:
            let call = row.systemCalls.first.map { " on \($0.name)" } ?? ""
            return "\(ms) \(row.hangType): main thread \(kind == .blocked ? "blocked" : "partly blocked")\(call)\(where_)"
        }
    }

    /// The deepest app frame that still covers at least half of the thread's time on the heaviest path.
    static func dominantAppFrame(in thread: CallTreeNode) -> CallTreeNode? {
        var best: CallTreeNode?
        var current = thread
        let total = thread.totalTimeMs
        while let next = current.children.max(by: { $0.totalTimeMs < $1.totalTimeMs }), next.totalTimeMs >= total * 0.5 {
            if next.tier == .app && !isCompilerGenerated(next.symbolName) { best = next.leaf }
            current = next
        }
        return best
    }

    /// The path from the thread to the first node named `symbol` along the heaviest branch.
    static func stack(to symbol: String, in thread: CallTreeNode) -> [CallTreeNode] {
        var found: [CallTreeNode] = []
        var bestMs = -1.0
        thread.walk { node, ancestors in
            if node.symbolName.hasPrefix(symbol), node.totalTimeMs > bestMs {
                bestMs = node.totalTimeMs
                found = (ancestors + [node]).map(\.leaf)
            }
        }
        // Drop the process and thread nodes.
        return Array(found.dropFirst(found.first?.symbolName.hasPrefix("Main Thread") == true ? 1 : 0))
    }

    /// Heaviest path from a thread, pruned to start at the first app frame.
    static func prunedHeaviestStack(_ thread: CallTreeNode) -> [CallTreeNode] {
        prune(Array(thread.heaviestPath.dropFirst()))
    }

    /// Drops the run-loop / startup frames above the outermost meaningful app frame and caps length.
    static func prune(_ path: [CallTreeNode]) -> [CallTreeNode] {
        var frames = path.filter { !$0.symbolName.hasPrefix("Main Thread") }
        if let firstApp = frames.firstIndex(where: { $0.tier == .app && !isCompilerGenerated($0.symbolName) }) {
            frames = Array(frames[firstApp...])
        } else if frames.count > 12 {
            // No app code on this path: the frames nearest the leaf say the most.
            frames = Array(frames.suffix(12))
        }
        if frames.count > 48 { frames = Array(frames.prefix(24)) + Array(frames.suffix(24)) }
        return frames
    }

    struct AppTime {
        var frame: CallTreeNode
        var ms: Double
        var stack: [CallTreeNode]
    }

    /// Self time charged to the deepest app frame on each path, keyed by raw symbol key.
    static func appAttributedTime(_ thread: CallTreeNode) -> [String: AppTime] {
        var result: [String: AppTime] = [:]
        var path: [CallTreeNode] = []
        func recurse(_ node: CallTreeNode, owner: Int?) {
            var owner = owner
            if node.tier == .app && !isCompilerGenerated(node.symbolName) { owner = path.count }
            path.append(node)
            if node.selfTimeMs > 0, let owner {
                let frame = path[owner]
                let key = frame.rawSymbolKey
                if result[key] == nil {
                    result[key] = AppTime(frame: frame.leaf, ms: 0, stack: prune(Array(path.prefix(owner + 1)).map(\.leaf)))
                }
                result[key]!.ms += node.selfTimeMs
            }
            for child in node.children { recurse(child, owner: owner) }
            path.removeLast()
        }
        recurse(thread, owner: nil)
        return result
    }

    /// Inverted view: self time summed by symbol across the process.
    static func hotspots(_ process: CallTreeNode?) -> [Hotspot] {
        guard let process else { return [] }
        struct Acc {
            var node: CallTreeNode
            var selfMs = 0.0
            var mainMs = 0.0
            var callers: [String: (CallTreeNode, Double)] = [:]
        }
        var acc: [String: Acc] = [:]
        let total = process.totalTimeMs
        process.walk { node, ancestors in
            guard ancestors.count >= 2, node.selfTimeMs > 0 else { return }
            let key = node.rawSymbolKey + "|" + node.moduleName
            if acc[key] == nil { acc[key] = Acc(node: node.leaf) }
            acc[key]!.selfMs += node.selfTimeMs
            if ancestors.count > 1, ancestors[1].symbolName.hasPrefix("Main Thread") { acc[key]!.mainMs += node.selfTimeMs }
            if node.tier != .app, let caller = triggerFrame(ancestors: ancestors, rule: nil) {
                let existing = acc[key]!.callers[caller.rawSymbolKey]?.1 ?? 0
                acc[key]!.callers[caller.rawSymbolKey] = (caller, existing + node.selfTimeMs)
            }
        }
        return acc.values
            .sorted { $0.selfMs > $1.selfMs }
            .prefix(200)
            .map { a in
                Hotspot(symbolName: a.node.symbolName, rawSymbolKey: a.node.rawSymbolKey, moduleName: a.node.moduleName,
                        tier: a.node.tier, selfTimeMs: a.selfMs, selfPercent: total > 0 ? a.selfMs / total * 100 : 0,
                        mainThreadSelfTimeMs: a.mainMs, topAppCaller: a.callers.values.max { $0.1 < $1.1 }?.0,
                        sourceLocation: a.node.sourceLocation)
            }
    }
}

// MARK: - Finding group

struct FindingGroup {
    var rule: StackRule
    var trigger: CallTreeNode?
    var onMainThread: Bool
    var matches: [HeuristicsEngine.Match] = []
    var representativeStacks: [[CallTreeNode]] = []
    var linkedIncidents: [String] = []
    var linkedHangMs = 0.0
    var linkedHangTypes: [String] = []
    /// Impact not visible in the sampled profile (blocked waits, hang-only evidence).
    var extraMs = 0.0
    var blockingCall: String?
    /// The deepest system frame the blocked main thread was waiting in.
    var waitingIn: String?

    var totalMs: Double { matches.reduce(0) { $0 + $1.attributedMs } }
    var impactedMs: Double { max(totalMs, extraMs) }

    mutating func add(_ match: HeuristicsEngine.Match) {
        matches.append(match)
    }

    mutating func link(_ incident: String, durationMs: Double, hangType: String) {
        guard !linkedIncidents.contains(incident) else { return }
        linkedIncidents.append(incident)
        linkedHangMs += durationMs
        linkedHangTypes.append(hangType)
    }

    var topTrigger: CallTreeNode? {
        var byKey: [String: (CallTreeNode, Double)] = [:]
        for match in matches {
            guard let trigger = match.trigger else { continue }
            byKey[trigger.rawSymbolKey, default: (trigger, 0)].1 += match.attributedMs
        }
        return byKey.values.max { $0.1 < $1.1 }?.0
    }

    func makeFinding(mainThreadMs: Double, totalMs processMs: Double) -> RankedFinding {
        let impacted = impactedMs
        let severity: IncidentSeverity = {
            if impacted >= 2000 || linkedHangTypes.contains(where: { $0.lowercased().contains("severe") }) { return .critical }
            if impacted >= 250 || linkedHangTypes.contains(where: { $0.lowercased() == "hang" }) { return .severe }
            if impacted >= 50 || !linkedIncidents.isEmpty { return .warning }
            return .info
        }()
        let weight = (onMainThread ? 1.0 : 0.4) * (linkedIncidents.isEmpty ? 1.0 : 1.5)

        var stacks = representativeStacks
        for match in matches.sorted(by: { $0.attributedMs > $1.attributedMs }).prefix(3 - min(3, stacks.count)) {
            let path = (match.ancestors + [match.node]).map(\.leaf) + Self.heaviestTail(of: match.node)
            stacks.append(HeuristicsEngine.prune(Array(path.dropFirst(2))))
        }

        var title = rule.title
        if let trigger, rule.id != "LOCK-MUTEX-CONTENTION" {
            title += " in \(Formatting.shortSymbol(trigger.symbolName))"
        }
        if let blockingCall, rule.id == "HANG-BLOCKED-MAIN" {
            title = "Main thread blocked on \(blockingCall)"
            if let where_ = trigger.map({ Formatting.shortSymbol($0.symbolName) }) ?? waitingIn.map({ Formatting.shortSymbol($0) }) {
                title += " in \(where_)"
            }
        }

        var summary = "\(Formatting.ms(impacted))"
        if !linkedIncidents.isEmpty {
            summary += " across \(linkedIncidents.count) hang\(linkedIncidents.count == 1 ? "" : "s")"
        } else if matches.count > 1 {
            summary += " across \(matches.count) call paths"
        }
        let base = onMainThread ? mainThreadMs : processMs
        if base > 0 && totalMs > 0 {
            summary += " (\(Formatting.percent(totalMs / base * 100)) of \(onMainThread ? "main-thread" : "sampled") time)"
        }

        // Search terms: the trigger, then its two nearest meaningful app callers.
        var terms: [String] = []
        if let trigger { terms += SymbolNormalizer.searchTerms(for: trigger.symbolName) }
        if let stack = stacks.first {
            let appFrames = stack.filter { $0.tier == .app && !HeuristicsEngine.isCompilerGenerated($0.symbolName) }
            let triggerIndex = trigger.flatMap { t in appFrames.lastIndex { $0.rawSymbolKey == t.rawSymbolKey } } ?? appFrames.count
            for frame in appFrames.prefix(triggerIndex).suffix(2).reversed() {
                terms += SymbolNormalizer.searchTerms(for: frame.symbolName)
            }
        }
        if let blockingCall { terms.append(blockingCall) }
        if trigger == nil, let waitingIn { terms += SymbolNormalizer.searchTerms(for: waitingIn).prefix(1) }
        terms += rule.extraSearchTerms
        var seen = Set<String>()
        terms = terms.filter { seen.insert($0).inserted }

        let id = "\(rule.id)-\(Self.shortHash(rule.id + (trigger?.rawSymbolKey ?? "")))"
        return RankedFinding(
            id: id, ruleID: rule.id, pillar: linkedIncidents.isEmpty ? rule.pillar : (rule.pillar == .timeProfiler ? .timeProfiler : .hangsAndHitches),
            severity: severity, impactScore: impacted * weight, title: title, impactSummary: summary,
            impactedTimeMs: impacted, occurrenceCount: max(linkedIncidents.count, matches.count, 1),
            explanation: rule.explanation, recommendation: rule.recommendation, triggerAppFrame: trigger,
            representativeStacks: Array(stacks.prefix(3)), sourceSearchTerms: Array(terms.prefix(10)),
            linkedIncidentIDs: linkedIncidents)
    }

    static func heaviestTail(of node: CallTreeNode) -> [CallTreeNode] {
        Array(node.heaviestPath.dropFirst())
    }

    static func shortHash(_ s: String) -> String {
        var hash: UInt32 = 2166136261
        for byte in s.utf8 { hash = (hash ^ UInt32(byte)) &* 16777619 }
        return String(hash, radix: 36)
    }
}
