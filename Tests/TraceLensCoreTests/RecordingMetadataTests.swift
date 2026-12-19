import Foundation
import SQLite3
import Testing
import TraceLensCLI
@testable import TraceLensCore

private let checkoutMetadata = RecordingMetadata(
    flowLabel: "Checkout", buildID: "sim-cart-iphone17pro", preset: .cpuAndHangs,
    buildConfiguration: "Release", binaryID: "1B2C3D4E-0000-4000-8000-00000000ABCD")

private func temporaryRoot() -> URL {
    FileManager.default.temporaryDirectory.appendingPathComponent("tracelens-meta-\(UUID().uuidString)")
}

@Suite("Result recording metadata in the store")
struct RecordingMetadataStoreTests {
    @Test func savedMetadataRoundTripsAndSurvivesRename() async throws {
        let root = temporaryRoot()
        defer { try? FileManager.default.removeItem(at: root) }
        let store = try SharedResultStore(paths: StorePaths(root: root))
        let trace = try await Fixtures.analyzed()

        let recorded = try await store.save(trace, source: .recorded(buildID: "sim-cart-iphone17pro"), cacheKey: "a",
                                            metadata: checkoutMetadata)
        let imported = try await store.save(trace, source: .imported, cacheKey: "b")
        try await store.rename(recorded.resultID, label: "Checkout before fix")

        // A second connection (like the CLI) reads what the first wrote.
        let other = try SharedResultStore(paths: StorePaths(root: root))
        let reread = try #require(try await other.record(recorded.resultID))
        #expect(reread.recordingMetadata == checkoutMetadata)
        #expect(reread.label == "Checkout before fix")
        #expect(try await other.record(imported.resultID)?.recordingMetadata == RecordingMetadata())
        #expect(try await other.list(flowLabel: "Checkout", buildID: "sim-cart-iphone17pro").map(\.resultID) == [recorded.resultID])
        #expect(try await other.list(flowLabel: "Checkout", buildID: "dev-other").isEmpty)
    }

    @Test func recordedSourceFillsTheBuildIDWhenMetadataLacksIt() async throws {
        let root = temporaryRoot()
        defer { try? FileManager.default.removeItem(at: root) }
        let store = try SharedResultStore(paths: StorePaths(root: root))

        let record = try await store.save(try await Fixtures.analyzed(), source: .recorded(buildID: "sim-x"), cacheKey: nil)

        #expect(record.buildID == "sim-x")
        #expect(try await store.record(record.resultID)?.buildID == "sim-x")
    }

    @Test func migratesAnOlderStoreWithoutLosingResults() async throws {
        let root = temporaryRoot()
        defer { try? FileManager.default.removeItem(at: root) }
        let legacy = try LegacyStore(root: root)
        legacy.insert(id: "res_20261201_001", source: .imported)
        legacy.insert(id: "res_20261201_002", source: .recorded(buildID: "sim-old"))
        legacy.close()

        let store = try SharedResultStore(paths: StorePaths(root: root))

        let results = try await store.list()
        #expect(Set(results.map(\.resultID)) == ["res_20261201_001", "res_20261201_002"])
        #expect(results.allSatisfy { $0.verdictSummary == "Legacy result" && $0.flowLabel == nil && $0.preset == nil })
        #expect(try await store.record("res_20261201_002")?.buildID == "sim-old")
        #expect(try await store.record("res_20261201_001")?.buildID == nil)
        let inspect = try LegacyStore(root: root)
        defer { inspect.close() }
        #expect(inspect.userVersion == SharedResultStore.schemaVersion)
        #expect(inspect.columns.isSuperset(of: ["flow_label", "build_id"]))
        #expect(inspect.text("SELECT build_id FROM results WHERE result_id = 'res_20261201_002';") == "sim-old")

        // New Results land next to the old ones, and reopening doesn't migrate again.
        _ = try await store.save(try await Fixtures.analyzed(), source: .imported, cacheKey: nil)
        #expect(try await SharedResultStore(paths: StorePaths(root: root)).list().count == 3)
    }

    @Test func appAndCLIOpeningAnOlderStoreAtOnceBothSucceed() async throws {
        let root = temporaryRoot()
        defer { try? FileManager.default.removeItem(at: root) }
        let legacy = try LegacyStore(root: root)
        for n in 1...20 { legacy.insert(id: String(format: "res_20261201_%03d", n), source: .recorded(buildID: "sim-\(n)")) }
        legacy.close()

        let counts = try await withThrowingTaskGroup(of: Int.self) { group in
            for _ in 0..<6 {
                group.addTask { try await SharedResultStore(paths: StorePaths(root: root)).list(limit: 100).count }
            }
            return try await group.reduce(into: []) { $0.append($1) }
        }

        #expect(counts == Array(repeating: 20, count: 6))
        let inspect = try LegacyStore(root: root)
        defer { inspect.close() }
        #expect(inspect.userVersion == SharedResultStore.schemaVersion)
    }

    @Test func anOlderAppKeepsWritingToAMigratedStore() async throws {
        let root = temporaryRoot()
        defer { try? FileManager.default.removeItem(at: root) }
        let store = try SharedResultStore(paths: StorePaths(root: root))

        // An older build of the app inserts with only the columns it knows about.
        let legacy = try LegacyStore(root: root)
        legacy.insert(id: "res_20261201_001", source: .recorded(buildID: "sim-old"))
        legacy.close()

        let record = try #require(try await store.record("res_20261201_001"))
        #expect(record.buildID == "sim-old")
        #expect(record.flowLabel == nil)
    }
}

@Suite("Recording metadata from a Recording")
struct RecordingMetadataRecordingTests {
    @Test func activeRecordingCarriesMetadataIntoItsAnalysis() {
        let recording = ActiveRecording(
            sessionID: "rec_1", pid: 1, tracePath: "/t/rec_1.trace", logPath: "/dev/null", label: "Checkout",
            buildID: "sim-cart-iphone17pro", destinationUDID: "SIM1", destinationName: "iPhone 17 Pro", isSimulator: true,
            appPath: "/a.app", bundleID: "com.example.cart", dsymPath: nil, preset: .cpuAndHangs, instruments: [], notes: [],
            startedAt: Date(), timeLimitSeconds: nil, buildConfiguration: "Release",
            binaryID: "1B2C3D4E-0000-4000-8000-00000000ABCD", flowLabel: "Checkout")

        #expect(recording.analysisRequest.metadata == checkoutMetadata)
    }

    /// A RecordTarget whose build has a real executable on disk, so its binary id can be read.
    private func targetWithExecutable(in root: URL) throws -> RecordTarget {
        let app = root.appendingPathComponent("Release-iphonesimulator/Cart.app")
        try FileManager.default.createDirectory(at: app, withIntermediateDirectories: true)
        try Data("not a Mach-O".utf8).write(to: app.appendingPathComponent("Cart"))
        let build = DiscoveredBuild(appPath: app.path, bundleID: "com.example.cart", displayName: "Cart", executableName: "Cart",
                                    platform: .iphonesimulator, configuration: "Release", modifiedAt: Date(), dsymPath: nil)
        return RecordTarget(buildID: "sim-cart-iphone17pro", destination: BuildDiscoveryTests.sim, build: build)
    }

    private func startedRecording(_ request: RecordingRequest) -> ActiveRecording {
        let plan = RecordingPlan.make(preset: request.preset, simulator: true, available: nil)
        return RecordingService.makeActiveRecording(
            request: request, plan: plan, sessionID: "rec_1", pid: 1, trace: URL(fileURLWithPath: "/t/rec_1.trace"),
            log: URL(fileURLWithPath: "/t/rec_1.log"), startedAt: Date())
    }

    @Test func startingARecordingFillsTheFlowTargetPresetAndBuild() throws {
        let root = temporaryRoot()
        defer { try? FileManager.default.removeItem(at: root) }
        let target = try targetWithExecutable(in: root)

        let recording = startedRecording(RecordingRequest(target: target, label: "Checkout", flowLabel: "Checkout", preset: .cpuAndHangs))

        #expect(recording.metadata.flowLabel == "Checkout")
        #expect(recording.metadata.buildID == "sim-cart-iphone17pro")
        #expect(recording.metadata.preset == .cpuAndHangs)
        #expect(recording.metadata.buildConfiguration == "Release")
        #expect(recording.metadata.binaryID?.hasPrefix("sha256:") == true)
    }

    @Test func attachingLeavesTheBinaryUnknown() throws {
        let root = temporaryRoot()
        defer { try? FileManager.default.removeItem(at: root) }
        let target = try targetWithExecutable(in: root)

        let recording = startedRecording(RecordingRequest(target: target, label: "Checkout", flowLabel: "Checkout", mode: .attach(pid: 42)))

        // The running process may be an older build than the one in DerivedData.
        #expect(recording.metadata.binaryID == nil)
        #expect(recording.metadata.buildConfiguration == "Release")
    }

    @Test func anUnnamedRecordingHasNoFlow() throws {
        let root = temporaryRoot()
        defer { try? FileManager.default.removeItem(at: root) }
        let target = try targetWithExecutable(in: root)

        let recording = startedRecording(RecordingRequest(target: target, label: "Recording Dec 19, 10:00"))

        #expect(recording.label == "Recording Dec 19, 10:00")
        #expect(recording.metadata.flowLabel == nil)
    }

    @Test func activeRecordingFromAnOlderBuildStillDecodes() throws {
        let json = """
            {"sessionID":"rec_1","pid":1,"tracePath":"/t.trace","logPath":"/dev/null","label":"Checkout",
             "buildID":"sim-a","destinationUDID":"SIM1","destinationName":"iPhone","isSimulator":true,
             "appPath":"/a.app","bundleID":"com.example","preset":"all","instruments":[],"notes":[],
             "startedAt":"2026-12-19T10:00:00Z"}
            """
        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = .iso8601

        let recording = try decoder.decode(ActiveRecording.self, from: Data(json.utf8))

        #expect(recording.metadata == RecordingMetadata(buildID: "sim-a", preset: .allPillars))
    }

    @Test func analyzedRecordingStoresItsMetadata() async throws {
        let root = temporaryRoot()
        defer { try? FileManager.default.removeItem(at: root) }
        let trace = root.appendingPathComponent("rec.trace", isDirectory: true)
        try FileManager.default.createDirectory(at: trace, withIntermediateDirectories: true)
        let store = try SharedResultStore(paths: StorePaths(root: root))
        let orchestrator = TraceAnalysisOrchestrator(extractor: FixtureExtractor(), store: store)

        let request = AnalysisRequest(traceURL: trace, label: "Checkout", source: .recorded(buildID: "sim-cart-iphone17pro"),
                                      metadata: checkoutMetadata)
        let record = try #require(try await orchestrator.analyzeAndStore(request).record)

        #expect(try await store.record(record.resultID)?.recordingMetadata == checkoutMetadata)
    }
}

@Suite("Binary identifier")
struct BinaryIdentifierTests {
    static let uuid = UUID(uuidString: "0A1B2C3D-4E5F-6071-8293-A4B5C6D7E8F9")!

    /// A minimal 64-bit Mach-O: header, one unrelated load command, then LC_UUID.
    static func thinMachO(uuid: UUID) -> Data {
        var data = Data()
        func u32(_ v: UInt32) { withUnsafeBytes(of: v.littleEndian) { data.append(contentsOf: $0) } }
        u32(0xFEED_FACF); u32(0x0100_000C); u32(0); u32(2)  // magic, arm64, subtype, MH_EXECUTE
        u32(2); u32(16 + 24); u32(0); u32(0)  // ncmds, sizeofcmds, flags, reserved
        u32(0x32); u32(16); u32(0); u32(0)  // LC_BUILD_VERSION stub
        u32(0x1B); u32(24)  // LC_UUID
        withUnsafeBytes(of: uuid.uuid) { data.append(contentsOf: $0) }
        return data
    }

    static func write(_ data: Data) throws -> URL {
        let url = FileManager.default.temporaryDirectory.appendingPathComponent("tl-bin-\(UUID().uuidString)")
        try data.write(to: url)
        return url
    }

    @Test func readsTheMachOUUID() throws {
        let url = try Self.write(Self.thinMachO(uuid: Self.uuid))
        defer { try? FileManager.default.removeItem(at: url) }

        #expect(BinaryIdentifier.identify(executable: url) == Self.uuid.uuidString)
    }

    @Test func readsEverySliceOfAUniversalBinary() throws {
        let other = UUID(uuidString: "FFFFFFFF-0000-1111-2222-333333333333")!
        let slices = [Self.thinMachO(uuid: Self.uuid), Self.thinMachO(uuid: other)]
        var fat = Data()
        func u32(_ v: UInt32) { withUnsafeBytes(of: v.bigEndian) { fat.append(contentsOf: $0) } }
        u32(0xCAFE_BABE); u32(2)
        var offset = 4096
        for slice in slices {
            u32(0x0100_000C); u32(0); u32(UInt32(offset)); u32(UInt32(slice.count)); u32(12)
            offset += 4096
        }
        for (index, slice) in slices.enumerated() {
            fat.append(Data(count: 4096 * (index + 1) - fat.count))
            fat.append(slice)
        }
        let url = try Self.write(fat)
        defer { try? FileManager.default.removeItem(at: url) }

        #expect(BinaryIdentifier.identify(executable: url) == "\(Self.uuid.uuidString),\(other.uuidString)")
    }

    @Test func fallsBackToAContentHash() throws {
        let url = try Self.write(Data("not a Mach-O".utf8))
        defer { try? FileManager.default.removeItem(at: url) }

        let id = try #require(BinaryIdentifier.identify(executable: url))
        #expect(id.hasPrefix("sha256:"))
        #expect(id.count == "sha256:".count + 64)
        #expect(BinaryIdentifier.identify(executable: url.appendingPathExtension("missing")) == nil)
    }
}

@Suite("tracelens show and list with recording metadata")
struct CLIRecordingMetadataTests {
    func storeRecordedResult(_ cli: CLIHarness) async throws -> String {
        let store = try SharedResultStore(paths: cli.paths)
        return try await store.save(try await Fixtures.analyzed(), source: .recorded(buildID: "sim-cart-iphone17pro"),
                                    cacheKey: nil, metadata: checkoutMetadata).resultID
    }

    @Test func showPrintsFlowTargetPresetAndBuild() async throws {
        let cli = try CLIHarness()
        let id = try await storeRecordedResult(cli)

        let markdown = await cli.run("show", id)
        let json = try await cli.run("show", id, "--json").json()

        #expect(markdown.exitCode == 0)
        #expect(markdown.stdout.contains(
            "Flow Checkout · Target `sim-cart-iphone17pro` · Preset CPU & Hangs · Release · Binary `1B2C3D4E-0000-4000-8000-00000000ABCD`"))
        #expect(json["flowLabel"] as? String == "Checkout")
        #expect(json["buildID"] as? String == "sim-cart-iphone17pro")
        #expect(json["preset"] as? String == "cpu-hangs")
        #expect(json["buildConfiguration"] as? String == "Release")
        #expect(json["binaryID"] as? String == "1B2C3D4E-0000-4000-8000-00000000ABCD")
        #expect(json["findings"] != nil)
    }

    @Test func listPrintsFlowTargetPresetAndBuild() async throws {
        let cli = try CLIHarness()
        let id = try await storeRecordedResult(cli)
        let importedID = try await cli.analyzeFixture()

        let markdown = await cli.run("list")
        let json = try await cli.run("list", "--json").json()

        #expect(markdown.stdout.contains("| Id | Label | Flow | Target | Preset | Configuration | Binary | Process | Verdict | Findings | Analyzed |"))
        #expect(markdown.stdout.contains("| \(id) | "))
        #expect(markdown.stdout.contains(" | Checkout | sim-cart-iphone17pro | CPU & Hangs | Release | 1B2C3D4E-0000-4000-8000-00000000ABCD | "))
        let results = try #require(json["results"] as? [[String: Any]])
        let recorded = try #require(results.first { $0["resultID"] as? String == id })
        #expect(recorded["flowLabel"] as? String == "Checkout")
        #expect(recorded["preset"] as? String == "cpu-hangs")
        #expect(recorded["buildConfiguration"] as? String == "Release")
        #expect(recorded["binaryID"] as? String == "1B2C3D4E-0000-4000-8000-00000000ABCD")
        // Imported traces leave what they don't know empty.
        let imported = try #require(results.first { $0["resultID"] as? String == importedID })
        #expect(imported["flowLabel"] == nil)
        #expect(imported["buildID"] == nil)
    }

    @Test func showOfAnImportedTraceHasNoRecordingLine() async throws {
        let cli = try CLIHarness()
        let id = try await cli.analyzeFixture()

        let markdown = await cli.run("show", id)

        #expect(markdown.exitCode == 0)
        #expect(!markdown.stdout.contains("Target `"))
        #expect(!markdown.stdout.contains("Preset "))
        #expect(!markdown.stdout.contains("Binary `"))
    }
}

/// A store in the original (schema version 0) layout, written the way older app builds wrote it.
private final class LegacyStore {
    private var db: OpaquePointer?

    init(root: URL) throws {
        try FileManager.default.createDirectory(at: root, withIntermediateDirectories: true)
        guard sqlite3_open(root.appendingPathComponent("results.sqlite").path, &db) == SQLITE_OK else { throw StoreError.sqlite("open") }
        sqlite3_busy_timeout(db, 5_000)
        exec("""
            PRAGMA journal_mode=WAL;
            CREATE TABLE IF NOT EXISTS results (
                result_id TEXT PRIMARY KEY, label TEXT NOT NULL, created_at REAL NOT NULL,
                trace_path TEXT NOT NULL, cache_key TEXT, record_json TEXT NOT NULL);
            CREATE INDEX IF NOT EXISTS results_created ON results(created_at DESC);
            CREATE INDEX IF NOT EXISTS results_cache ON results(cache_key);
            """)
    }

    func insert(id: String, source: TraceSource) {
        let record = TraceResultRecord(
            resultID: id, label: "Old \(id)", createdAt: Date(timeIntervalSince1970: 1_800_000_000), tracePath: "/old.trace",
            source: source, scope: TraceScope(runNumber: 1), capabilities: TraceCapabilities(), symbolicationRatio: 1,
            healthLevel: .healthy, verdictSummary: "Legacy result", hangCount: 0, worstHangMs: 0, findingCount: 0,
            topFindingTitles: [], processName: "Cart", durationSeconds: 10)
        var json = try! JSONSerialization.jsonObject(with: try! SharedResultStore.encoder.encode(record)) as! [String: Any]
        for key in ["flowLabel", "buildID", "preset", "buildConfiguration", "binaryID"] { json[key] = nil }
        let text = String(decoding: try! JSONSerialization.data(withJSONObject: json), as: UTF8.self)
        exec("""
            INSERT INTO results (result_id, label, created_at, trace_path, cache_key, record_json)
            VALUES ('\(id)', 'Old \(id)', 1800000000, '/old.trace', NULL, '\(text.replacingOccurrences(of: "'", with: "''"))');
            """)
    }

    var userVersion: Int { Int(text("PRAGMA user_version;") ?? "") ?? -1 }
    var columns: Set<String> { Set(texts("SELECT name FROM pragma_table_info('results');")) }

    func text(_ sql: String) -> String? { texts(sql).first }

    func texts(_ sql: String) -> [String] {
        var stmt: OpaquePointer?
        sqlite3_prepare_v2(db, sql, -1, &stmt, nil)
        defer { sqlite3_finalize(stmt) }
        var rows: [String] = []
        while sqlite3_step(stmt) == SQLITE_ROW { rows.append(sqlite3_column_text(stmt, 0).map { String(cString: $0) } ?? "") }
        return rows
    }

    func exec(_ sql: String) {
        let rc = sqlite3_exec(db, sql, nil, nil, nil)
        precondition(rc == SQLITE_OK, String(cString: sqlite3_errmsg(db)))
    }

    func close() {
        sqlite3_close(db)
        db = nil
    }
}
