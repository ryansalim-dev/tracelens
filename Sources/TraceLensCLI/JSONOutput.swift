import Foundation
import TraceLensCore

/// JSON shapes printed with `--json`. Field names are part of the CLI's contract.
enum JSONOutput {
    static func encode<T: Encodable>(_ value: T) throws -> String {
        let encoder = JSONEncoder()
        encoder.outputFormatting = [.prettyPrinted, .sortedKeys, .withoutEscapingSlashes]
        encoder.dateEncodingStrategy = .iso8601
        return String(decoding: try encoder.encode(value), as: UTF8.self)
    }
}

/// One stored Result, as `analyze` and `list` print it.
struct ResultSummaryJSON: Encodable {
    var resultID: String
    var label: String
    var createdAt: Date
    var tracePath: String
    var processName: String?
    var verdict: ResultDetailJSON.Verdict
    var findingCount: Int
    var hangCount: Int
    var durationSeconds: Double
    var flowLabel: String?
    var buildID: String?
    var preset: String?
    var buildConfiguration: String?
    var binaryID: String?

    init(_ record: TraceResultRecord) {
        resultID = record.resultID
        label = record.label
        createdAt = record.createdAt
        tracePath = record.tracePath
        processName = record.processName
        verdict = ResultDetailJSON.Verdict(level: record.healthLevel.displayName, summary: record.verdictSummary)
        findingCount = record.findingCount
        hangCount = record.hangCount
        durationSeconds = record.durationSeconds
        flowLabel = record.flowLabel
        buildID = record.buildID
        preset = record.preset?.rawValue
        buildConfiguration = record.buildConfiguration
        binaryID = record.binaryID
    }
}

/// A Result's Verdict and ranked Findings, as `show --json` prints it.
struct ResultDetailJSON: Encodable {
    struct Verdict: Encodable {
        var level: String
        var summary: String
    }

    struct Metrics: Encodable {
        var durationSeconds: Double
        var mainThreadCPUPercent: Double
        var hangCount: Int
        var totalHangMs: Double
        var worstHangMs: Double
        var appFrameSymbolicationRatio: Double
    }

    struct Finding: Encodable {
        var rank: Int
        var id: String
        var ruleID: String
        var pillar: String
        var severity: String
        var title: String
        var impactSummary: String
        var impactedTimeMs: Double
        var occurrenceCount: Int
        var sourceSearchTerms: [String]
    }

    var resultID: String
    var label: String
    var createdAt: Date
    var tracePath: String
    var processName: String?
    var verdict: Verdict
    var metrics: Metrics
    var findings: [Finding]
    var flowLabel: String?
    var buildID: String?
    var preset: String?
    var buildConfiguration: String?
    var binaryID: String?

    init(record: TraceResultRecord, trace: AnalyzedTrace) {
        resultID = record.resultID
        label = trace.label
        createdAt = record.createdAt
        tracePath = record.tracePath
        processName = record.processName
        flowLabel = record.flowLabel
        buildID = record.buildID
        preset = record.preset?.rawValue
        buildConfiguration = record.buildConfiguration
        binaryID = record.binaryID
        verdict = Verdict(level: trace.verdict.level.displayName, summary: trace.verdict.summary)
        let traceMetrics = trace.metrics
        metrics = Metrics(
            durationSeconds: traceMetrics.durationSeconds, mainThreadCPUPercent: traceMetrics.mainThreadCPUPercent,
            hangCount: traceMetrics.hangCount, totalHangMs: traceMetrics.totalHangMs, worstHangMs: traceMetrics.worstHangMs,
            appFrameSymbolicationRatio: traceMetrics.appFrameSymbolicationRatio)
        findings = trace.findings.enumerated().map { index, finding in
            Finding(rank: index + 1, id: finding.id, ruleID: finding.ruleID, pillar: finding.pillar.displayName,
                    severity: finding.severity.displayName, title: finding.title, impactSummary: finding.impactSummary,
                    impactedTimeMs: finding.impactedTimeMs, occurrenceCount: finding.occurrenceCount,
                    sourceSearchTerms: finding.sourceSearchTerms)
        }
    }
}
