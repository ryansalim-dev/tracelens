// HitchyCart: a deliberately slow sample app used to record real Instruments
// fixtures for TraceLens. Every scenario here is a known anti-pattern; do not
// copy any of it into real code.
//
// The app runs its scenarios on a fixed schedule after launch so it can be
// traced headless on a simulator with no interaction.

import SwiftUI
import Foundation

@main
struct HitchyCartApp: App {
    @State private var store = CartStore()

    var body: some Scene {
        WindowGroup {
            CartScreen(store: store)
                .task { await ScenarioRunner(store: store).runAll() }
        }
    }
}

// MARK: - Model

struct CartItem: Codable, Identifiable, Hashable {
    var id: Int
    var title: String
    var subtitle: String
    var priceCents: Int
    var tags: [String]
    var attributes: [String: String]
}

struct CartResponse: Codable {
    var items: [CartItem]
    var promoCodes: [String]
}

@Observable
@MainActor
final class CartStore {
    var items: [CartItem] = []
    var tick: Int = 0
    var status: String = "Idle"
}

// MARK: - Scenarios

@MainActor
struct ScenarioRunner {
    let store: CartStore

    func runAll() async {
        let only = ProcessInfo.processInfo.environment["HITCHY_ONLY"]
        func enabled(_ name: String) -> Bool { only == nil || only == name }

        try? await Task.sleep(for: .seconds(2))

        if enabled("json") {
            store.status = "Decoding cart"
            let payload = PayloadFactory.makeCartPayload(itemCount: 60_000)
            store.items = Array(CartViewModel().handlePayload(payload).prefix(200))
            try? await Task.sleep(for: .milliseconds(800))
        }
        if enabled("io") {
            store.status = "Saving cart"
            CartPersistence.saveSnapshotSynchronously(store.items, repetitions: 40)
            try? await Task.sleep(for: .milliseconds(800))
        }
        if enabled("semaphore") {
            store.status = "Waiting on pricing"
            PricingClient.fetchPricesBlocking()
            try? await Task.sleep(for: .milliseconds(800))
        }
        if enabled("regex") {
            store.status = "Validating promo codes"
            PromoValidator.validateAll(count: 25_000)
            try? await Task.sleep(for: .milliseconds(800))
        }
        if enabled("swiftui") {
            store.status = "Animating badge"
            for _ in 0..<180 {
                store.tick += 1
                try? await Task.sleep(for: .milliseconds(8))
            }
            try? await Task.sleep(for: .milliseconds(500))
        }
        if enabled("concurrency") {
            store.status = "Syncing inventory"
            await ConcurrencyScenarios.run()
            try? await Task.sleep(for: .milliseconds(800))
        }
        store.status = "Done"
    }
}

enum PayloadFactory {
    static func makeCartPayload(itemCount: Int) -> Data {
        var items: [CartItem] = []
        items.reserveCapacity(itemCount)
        for i in 0..<itemCount {
            items.append(CartItem(
                id: i,
                title: "Item \(i)",
                subtitle: "A very descriptive subtitle for item number \(i)",
                priceCents: (i * 37) % 10_000,
                tags: ["fresh", "promo-\(i % 17)", "aisle-\(i % 9)"],
                attributes: ["color": "c\(i % 5)", "size": "s\(i % 3)", "origin": "o\(i % 11)"]
            ))
        }
        let response = CartResponse(items: items, promoCodes: (0..<500).map { "PROMO\($0)" })
        return try! JSONEncoder().encode(response)
    }
}

struct CartViewModel {
    func handlePayload(_ data: Data) -> [CartItem] {
        FeedMapper.parseCartResponse(data).items
    }
}

enum FeedMapper {
    @inline(never)
    static func parseCartResponse(_ data: Data) -> CartResponse {
        // Anti-pattern: synchronous JSON decoding on the main thread.
        try! JSONDecoder().decode(CartResponse.self, from: data)
    }
}

enum CartPersistence {
    @inline(never)
    static func saveSnapshotSynchronously(_ items: [CartItem], repetitions: Int) {
        // Anti-pattern: synchronous file I/O on the main thread.
        let url = FileManager.default.temporaryDirectory.appendingPathComponent("cart-snapshot.json")
        let blob = try! JSONEncoder().encode(Array(repeating: items, count: 20).flatMap { $0 })
        for _ in 0..<repetitions {
            try! blob.write(to: url, options: .atomic)
            _ = try! Data(contentsOf: url)
            UserDefaults.standard.set(blob.count, forKey: "lastSnapshotSize")
            UserDefaults.standard.synchronize()
        }
    }
}

enum PricingClient {
    @inline(never)
    static func fetchPricesBlocking() {
        // Anti-pattern: blocking the main thread on a semaphore.
        let semaphore = DispatchSemaphore(value: 0)
        DispatchQueue.global().asyncAfter(deadline: .now() + .milliseconds(650)) {
            semaphore.signal()
        }
        semaphore.wait()
    }
}

enum PromoValidator {
    @inline(never)
    static func validateAll(count: Int) {
        // Anti-pattern: compiling and running regexes in a hot loop on main.
        var valid = 0
        for i in 0..<count {
            let code = "PROMO-\(i)-XYZ-\(i * 7)"
            let regex = try! NSRegularExpression(pattern: "^PROMO-([0-9]+)-[A-Z]{3}-([0-9]+)$")
            if regex.firstMatch(in: code, range: NSRange(code.startIndex..., in: code)) != nil {
                valid += 1
            }
        }
        precondition(valid == count)
    }
}

// MARK: - Concurrency anti-patterns

actor InventoryLedger {
    private var counts: [Int: Int] = [:]

    func record(_ id: Int) {
        // Anti-pattern: slow synchronous work inside an actor, creating backlog.
        var acc = 0
        for i in 0..<40_000 { acc &+= (i ^ id) }
        counts[id, default: 0] += acc & 1
    }
}

enum ConcurrencyScenarios {
    static func run() async {
        let ledger = InventoryLedger()

        // Actor backlog: many callers contend for one actor.
        await withTaskGroup(of: Void.self) { group in
            for id in 0..<400 {
                group.addTask { await ledger.record(id) }
            }
        }

        // Task storm: thousands of tiny unstructured tasks.
        for i in 0..<3_000 {
            Task.detached { _ = i &* 31 }
        }

        // Unresumed continuation: leaked forever.
        Task.detached {
            await withCheckedContinuation { (_: CheckedContinuation<Void, Never>) in
                // Never resumed on purpose.
            }
        }

        // Pool starvation: blocking sleeps inside async tasks.
        await withTaskGroup(of: Void.self) { group in
            for _ in 0..<16 {
                group.addTask { usleep(150_000) }
            }
        }
    }
}

// MARK: - Views

struct CartScreen: View {
    let store: CartStore

    var body: some View {
        NavigationStack {
            VStack(spacing: 12) {
                Text(store.status).font(.headline)
                BadgeView(tick: store.tick)
                List(store.items.prefix(50)) { item in
                    CartRow(item: item, tick: store.tick)
                }
            }
            .navigationTitle("Hitchy Cart")
        }
    }
}

struct BadgeView: View {
    let tick: Int
    var body: some View {
        Text("\(tick)")
            .padding(8)
            .background(Circle().fill(.orange))
    }
}

struct CartRow: View {
    let item: CartItem
    let tick: Int

    var body: some View {
        // Anti-pattern: expensive work in body, re-run on every tick.
        let checksum = ExpensiveFormatter.checksum(for: item, salt: tick)
        HStack {
            VStack(alignment: .leading) {
                Text(item.title)
                Text(item.subtitle).font(.caption).foregroundStyle(.secondary)
            }
            Spacer()
            Text("\(checksum)").monospacedDigit()
        }
    }
}

enum ExpensiveFormatter {
    @inline(never)
    static func checksum(for item: CartItem, salt: Int) -> Int {
        var acc = salt
        for _ in 0..<2_000 {
            acc = acc &* 31 &+ item.title.hashValue &+ item.subtitle.count
        }
        return acc % 10_000
    }
}
