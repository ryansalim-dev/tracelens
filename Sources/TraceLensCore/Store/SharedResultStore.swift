import CryptoKit
import Foundation
import SQLite3

/// Locations inside `~/Library/Application Support/TraceLens/`.
public struct StorePaths: Sendable, Hashable {
    public var root: URL

    public init(root: URL) {
        self.root = root
    }

    /// The default store, overridable with `TRACELENS_HOME` (used by tests and the CLI).
    public static var `default`: StorePaths {
        resolved(environment: ProcessInfo.processInfo.environment)
    }

    /// The default store for the given environment: `TRACELENS_HOME` if set, else Application Support.
    public static func resolved(environment: [String: String]) -> StorePaths {
        if let override = environment["TRACELENS_HOME"], !override.isEmpty {
            return StorePaths(root: URL(fileURLWithPath: override, isDirectory: true))
        }
        let support = FileManager.default.urls(for: .applicationSupportDirectory, in: .userDomainMask).first!
        return StorePaths(root: support.appendingPathComponent("TraceLens", isDirectory: true))
    }

    public var database: URL { root.appendingPathComponent("results.sqlite") }
    public var databaseWAL: URL { root.appendingPathComponent("results.sqlite-wal") }
    public var activeRecording: URL { root.appendingPathComponent("active-recording.json") }
    /// The most recently stopped Recording, linked to its Result.
    public var lastRecording: URL { root.appendingPathComponent("last-recording.json") }
    public var traces: URL { root.appendingPathComponent("traces", isDirectory: true) }
    public var digests: URL { root.appendingPathComponent("digests", isDirectory: true) }
    public var symbolicated: URL { root.appendingPathComponent("symbolicated", isDirectory: true) }
    public var settings: URL { root.appendingPathComponent("settings.json") }

    public func createDirectories() throws {
        for dir in [root, traces, digests, symbolicated] {
            try FileManager.default.createDirectory(at: dir, withIntermediateDirectories: true)
        }
    }
}

public enum StoreError: Error, LocalizedError, Sendable {
    case sqlite(String)
    case notFound(String)

    public var errorDescription: String? {
        switch self {
        case .sqlite(let message): "Result store error: \(message)"
        case .notFound(let id): "No stored result with id \(id)."
        }
    }
}

/// WAL-mode SQLite index of results plus compressed `AnalyzedTrace` digests on disk.
/// Safe to use from the app and the CLI at the same time.
public actor SharedResultStore {
    public nonisolated let paths: StorePaths
    private let handle: SQLiteHandle
    private var db: OpaquePointer? { handle.pointer }

    public init(paths: StorePaths = .default) throws {
        self.paths = paths
        try paths.createDirectories()
        var handle: OpaquePointer?
        let flags = SQLITE_OPEN_READWRITE | SQLITE_OPEN_CREATE | SQLITE_OPEN_FULLMUTEX
        guard sqlite3_open_v2(paths.database.path, &handle, flags, nil) == SQLITE_OK else {
            let message = handle.map { String(cString: sqlite3_errmsg($0)) } ?? "open failed"
            sqlite3_close(handle)
            throw StoreError.sqlite(message)
        }
        sqlite3_busy_timeout(handle, 5_000)
        self.handle = SQLiteHandle(handle)
        try Self.exec(handle, "PRAGMA journal_mode=WAL;")
        try Self.exec(handle, "PRAGMA synchronous=NORMAL;")
        try Self.exec(handle, """
            CREATE TABLE IF NOT EXISTS results (
                result_id TEXT PRIMARY KEY,
                label TEXT NOT NULL,
                created_at REAL NOT NULL,
                trace_path TEXT NOT NULL,
                cache_key TEXT,
                record_json TEXT NOT NULL
            );
            CREATE INDEX IF NOT EXISTS results_created ON results(created_at DESC);
            CREATE INDEX IF NOT EXISTS results_cache ON results(cache_key);
            """)
        try Self.migrate(handle)
    }

    /// The store's schema version, kept in `PRAGMA user_version`.
    /// 0: the original table. 1: adds `flow_label` and `build_id` columns for finding
    /// Results of the same Flow on the same Target.
    static let schemaVersion = 1

    /// Upgrades an older store in place. Runs under `BEGIN IMMEDIATE`, so when the app
    /// and the CLI open the same store at once only one migrates and the other waits
    /// (busy timeout), then sees the finished schema. Only adds nullable columns, so
    /// older builds of the app that share the store keep reading and writing it.
    private static func migrate(_ db: OpaquePointer?) throws {
        guard try scalar(db, "PRAGMA user_version;") < schemaVersion else { return }
        try exec(db, "BEGIN IMMEDIATE;")
        do {
            let version = try scalar(db, "PRAGMA user_version;")
            if version < 1 {
                let columns = try texts(db, "SELECT name FROM pragma_table_info('results');")
                if !columns.contains("flow_label") { try exec(db, "ALTER TABLE results ADD COLUMN flow_label TEXT;") }
                if !columns.contains("build_id") { try exec(db, "ALTER TABLE results ADD COLUMN build_id TEXT;") }
                // Results recorded before this version know their Build id from their source.
                try exec(db, """
                    UPDATE results SET build_id = json_extract(record_json, '$.source.recorded.buildID')
                    WHERE build_id IS NULL;
                    CREATE INDEX IF NOT EXISTS results_flow ON results(flow_label, build_id, created_at DESC);
                    """)
            }
            if version < schemaVersion { try exec(db, "PRAGMA user_version = \(schemaVersion);") }
            try exec(db, "COMMIT;")
        } catch {
            try? exec(db, "ROLLBACK;")
            throw error
        }
    }


    // MARK: - Writes

    /// Saves a result and its digest. Returns the stored record (with its new result id).
    @discardableResult
    public func save(_ trace: AnalyzedTrace, source: TraceSource, cacheKey: String?, resultID: String? = nil,
                     metadata: RecordingMetadata = RecordingMetadata()) async throws -> TraceResultRecord {
        let id = try resultID ?? nextResultID(for: trace.analyzedAt)
        var metadata = metadata
        if metadata.buildID == nil, case .recorded(let buildID) = source { metadata.buildID = buildID }
        let record = TraceResultRecord(
            resultID: id, label: trace.label, createdAt: trace.analyzedAt, tracePath: trace.tracePath,
            source: source, scope: trace.scope, capabilities: trace.capabilities,
            symbolicationRatio: trace.metrics.appFrameSymbolicationRatio, healthLevel: trace.verdict.level,
            verdictSummary: trace.verdict.summary, hangCount: trace.metrics.hangCount,
            worstHangMs: trace.metrics.worstHangMs, findingCount: trace.findings.count,
            topFindingTitles: trace.findings.prefix(5).map(\.title),
            processName: trace.scope.processTitle.map { ProcessTrack(title: $0).name },
            durationSeconds: trace.metrics.durationSeconds, metadata: metadata)

        try await writeDigest(trace, id: id)
        let json = String(decoding: try Self.encoder.encode(record), as: UTF8.self)
        try run("""
            INSERT OR REPLACE INTO results (result_id, label, created_at, trace_path, cache_key, record_json, flow_label, build_id)
            VALUES (?, ?, ?, ?, ?, ?, ?, ?);
            """,
                [.text(id), .text(record.label), .double(record.createdAt.timeIntervalSince1970), .text(record.tracePath),
                 cacheKey.map { .text($0) } ?? .null, .text(json),
                 record.flowLabel.map { .text($0) } ?? .null, record.buildID.map { .text($0) } ?? .null])
        return record
    }

    public func delete(_ resultID: String) throws {
        try run("DELETE FROM results WHERE result_id = ?;", [.text(resultID)])
        try? FileManager.default.removeItem(at: digestURL(resultID))
    }

    public func rename(_ resultID: String, label: String) async throws {
        guard var record = try record(resultID) else { throw StoreError.notFound(resultID) }
        record.label = label
        if var digest = try await digest(resultID) {
            digest.label = label
            try await writeDigest(digest, id: resultID)
        }
        let json = String(decoding: try Self.encoder.encode(record), as: UTF8.self)
        try run("UPDATE results SET label = ?, record_json = ? WHERE result_id = ?;", [.text(label), .text(json), .text(resultID)])
    }

    // MARK: - Reads

    public func list(limit: Int = 50) throws -> [TraceResultRecord] {
        try query("SELECT record_json FROM results ORDER BY created_at DESC LIMIT ?;", [.int(limit)]).compactMap(Self.decodeRecord)
    }

    /// Results of one Flow on one Target, newest first. Pass `limit: nil` to return all matching Results.
    public func list(flowLabel: String, buildID: String, limit: Int? = 50) throws -> [TraceResultRecord] {
        if let limit {
            return try query("SELECT record_json FROM results WHERE flow_label = ? AND build_id = ? ORDER BY created_at DESC LIMIT ?;",
                             [.text(flowLabel), .text(buildID), .int(limit)]).compactMap(Self.decodeRecord)
        }
        return try query("SELECT record_json FROM results WHERE flow_label = ? AND build_id = ? ORDER BY created_at DESC;",
                         [.text(flowLabel), .text(buildID)]).compactMap(Self.decodeRecord)
    }

    public func record(_ resultID: String) throws -> TraceResultRecord? {
        try query("SELECT record_json FROM results WHERE result_id = ?;", [.text(resultID)]).first.flatMap(Self.decodeRecord)
    }

    public func record(cacheKey: String) throws -> TraceResultRecord? {
        try query("SELECT record_json FROM results WHERE cache_key = ? ORDER BY created_at DESC LIMIT 1;", [.text(cacheKey)])
            .first.flatMap(Self.decodeRecord)
    }

    /// Decodes a stored row. Rows written before Results stored their Build id take it from their source.
    private static func decodeRecord(_ json: String) -> TraceResultRecord? {
        guard var record = try? decoder.decode(TraceResultRecord.self, from: Data(json.utf8)) else { return nil }
        if record.buildID == nil, case .recorded(let buildID) = record.source { record.buildID = buildID }
        return record
    }

    public func digest(_ resultID: String) async throws -> AnalyzedTrace? {
        let url = digestURL(resultID)
        guard FileManager.default.fileExists(atPath: url.path) else { return nil }
        // Decoding the call tree recurses once per frame, so it runs on a large stack.
        return try await LargeStack.run {
            let compressed = try Data(contentsOf: url)
            let data = try (compressed as NSData).decompressed(using: .lzfse) as Data
            return try Self.decoder.decode(AnalyzedTrace.self, from: data)
        }
    }

    // MARK: - Helpers

    private func digestURL(_ id: String) -> URL { paths.digests.appendingPathComponent("\(id).json.lzfse") }

    private func writeDigest(_ trace: AnalyzedTrace, id: String) async throws {
        let url = digestURL(id)
        try await LargeStack.run {
            let data = try Self.encoder.encode(trace)
            let compressed = try (data as NSData).compressed(using: .lzfse) as Data
            try compressed.write(to: url, options: .atomic)
        }
    }

    private func nextResultID(for date: Date) throws -> String {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "en_US_POSIX")
        formatter.dateFormat = "yyyyMMdd"
        let prefix = "res_\(formatter.string(from: date))_"
        let existing = try query("SELECT result_id FROM results WHERE result_id LIKE ? ORDER BY result_id DESC LIMIT 1;", [.text(prefix + "%")])
        let last = existing.first.flatMap { Int($0.dropFirst(prefix.count)) } ?? 0
        return prefix + String(format: "%03d", last + 1)
    }

    static let encoder: JSONEncoder = {
        let e = JSONEncoder()
        e.dateEncodingStrategy = .secondsSince1970
        return e
    }()

    static let decoder: JSONDecoder = {
        let d = JSONDecoder()
        d.dateDecodingStrategy = .secondsSince1970
        return d
    }()

    enum Value {
        case text(String), int(Int), double(Double), null
    }

    private static func exec(_ db: OpaquePointer?, _ sql: String) throws {
        var error: UnsafeMutablePointer<CChar>?
        guard sqlite3_exec(db, sql, nil, nil, &error) == SQLITE_OK else {
            let message = error.map { String(cString: $0) } ?? "exec failed"
            sqlite3_free(error)
            throw StoreError.sqlite(message)
        }
    }

    /// Runs a query on a raw connection and returns the first column of each row as text.
    private static func texts(_ db: OpaquePointer?, _ sql: String) throws -> [String] {
        var stmt: OpaquePointer?
        guard sqlite3_prepare_v2(db, sql, -1, &stmt, nil) == SQLITE_OK else { throw StoreError.sqlite(String(cString: sqlite3_errmsg(db))) }
        defer { sqlite3_finalize(stmt) }
        var rows: [String] = []
        while true {
            let rc = sqlite3_step(stmt)
            if rc == SQLITE_ROW {
                rows.append(sqlite3_column_text(stmt, 0).map { String(cString: $0) } ?? "")
            } else if rc == SQLITE_DONE {
                return rows
            } else {
                throw StoreError.sqlite(String(cString: sqlite3_errmsg(db)))
            }
        }
    }

    private static func scalar(_ db: OpaquePointer?, _ sql: String) throws -> Int {
        try texts(db, sql).first.flatMap { Int($0) } ?? 0
    }

    private func prepare(_ sql: String, _ values: [Value]) throws -> OpaquePointer? {
        var stmt: OpaquePointer?
        guard sqlite3_prepare_v2(db, sql, -1, &stmt, nil) == SQLITE_OK else {
            throw StoreError.sqlite(String(cString: sqlite3_errmsg(db)))
        }
        let transient = unsafeBitCast(-1, to: sqlite3_destructor_type.self)
        for (index, value) in values.enumerated() {
            let i = Int32(index + 1)
            switch value {
            case .text(let s): sqlite3_bind_text(stmt, i, s, -1, transient)
            case .int(let n): sqlite3_bind_int64(stmt, i, Int64(n))
            case .double(let d): sqlite3_bind_double(stmt, i, d)
            case .null: sqlite3_bind_null(stmt, i)
            }
        }
        return stmt
    }

    private func run(_ sql: String, _ values: [Value]) throws {
        let stmt = try prepare(sql, values)
        defer { sqlite3_finalize(stmt) }
        guard sqlite3_step(stmt) == SQLITE_DONE else { throw StoreError.sqlite(String(cString: sqlite3_errmsg(db))) }
    }

    /// Runs a query returning the first column of each row as text.
    private func query(_ sql: String, _ values: [Value]) throws -> [String] {
        let stmt = try prepare(sql, values)
        defer { sqlite3_finalize(stmt) }
        var rows: [String] = []
        while true {
            let rc = sqlite3_step(stmt)
            if rc == SQLITE_ROW {
                rows.append(sqlite3_column_text(stmt, 0).map { String(cString: $0) } ?? "")
            } else if rc == SQLITE_DONE {
                break
            } else {
                throw StoreError.sqlite(String(cString: sqlite3_errmsg(db)))
            }
        }
        return rows
    }

    // MARK: - Cache keys

    /// SHA-256 over the trace identity and analysis parameters.
    public nonisolated static func cacheKey(traceURL: URL, scope: TraceScope, symbolicated: Bool, parserSchemaVersion: String = AnalyzedTrace.schemaVersion) -> String {
        let fm = FileManager.default
        let path = traceURL.resolvingSymlinksInPath().standardizedFileURL.path
        let mtime = (try? fm.attributesOfItem(atPath: path)[.modificationDate] as? Date)?.timeIntervalSince1970 ?? 0
        var size: UInt64 = 0
        if let enumerator = fm.enumerator(at: traceURL, includingPropertiesForKeys: [.fileSizeKey]) {
            for case let url as URL in enumerator {
                size += UInt64((try? url.resourceValues(forKeys: [.fileSizeKey]).fileSize) ?? 0)
            }
        }
        let parts = [path, "\(mtime)", "\(size)", "\(scope.runNumber)", scope.processTitle ?? "",
                     "\(scope.timeStartNs ?? 0)-\(scope.timeEndNs ?? 0)", "\(symbolicated)", parserSchemaVersion]
        let digest = SHA256.hash(data: Data(parts.joined(separator: "|").utf8))
        return digest.map { String(format: "%02x", $0) }.joined()
    }
}

/// Owns the sqlite3 connection and closes it when the store goes away.
private final class SQLiteHandle: @unchecked Sendable {
    let pointer: OpaquePointer?
    init(_ pointer: OpaquePointer?) { self.pointer = pointer }
    deinit { sqlite3_close(pointer) }
}
