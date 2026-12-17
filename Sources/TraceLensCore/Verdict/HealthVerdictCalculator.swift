import Foundation

/// Health thresholds (Settings → Thresholds). Defaults follow Apple's Instruments bands.
public struct HealthThresholds: Sendable, Codable, Hashable {
    public var worstHangWarningMs: Double = 100
    public var worstHangCriticalMs: Double = 500
    public var hangRateWarningPerMin: Double = 1
    public var hangRateCriticalPerMin: Double = 3
    public var hitchRateWarningMsPerSec: Double = 5
    public var hitchRateCriticalMsPerSec: Double = 15
    public var mainThreadWarningPercent: Double = 40
    public var mainThreadCriticalPercent: Double = 75
    public var swiftUIBodyWarningMs: Double = 4
    public var swiftUIBodyCriticalMs: Double = 16

    public init() {}
}

/// Derives the Healthy / Needs Attention / Critical verdict with a reason for each metric.
public struct HealthVerdictCalculator: Sendable {
    public var thresholds: HealthThresholds

    public init(thresholds: HealthThresholds = .init()) {
        self.thresholds = thresholds
    }

    public func verdict(metrics: TraceMetrics, capabilities: TraceCapabilities) -> HealthVerdict {
        var reasons: [VerdictReason] = []
        let t = thresholds

        if capabilities.hasHangs {
            let worst = metrics.worstHangMs
            let level: HealthLevel = worst >= t.worstHangCriticalMs ? .critical : (worst >= t.worstHangWarningMs ? .needsAttention : .healthy)
            reasons.append(VerdictReason(
                metric: "Worst Single Hang", level: level,
                message: worst > 0 ? "Worst hang lasted \(Formatting.ms(worst))." : "No hangs were recorded."))

            let rate = metrics.hangsPerMinute
            let rateLevel: HealthLevel = rate > t.hangRateCriticalPerMin ? .critical : (metrics.hangCount > 0 ? .needsAttention : .healthy)
            reasons.append(VerdictReason(
                metric: "Hang Rate", level: rateLevel,
                message: "\(metrics.hangCount) hang\(metrics.hangCount == 1 ? "" : "s") in \(Formatting.number(metrics.durationSeconds))s (\(Formatting.number(rate)) per minute)."))
        }

        if capabilities.hasHitches {
            let rate = metrics.hitchMsPerSecond
            let level: HealthLevel = rate > t.hitchRateCriticalMsPerSec ? .critical : (rate >= t.hitchRateWarningMsPerSec ? .needsAttention : .healthy)
            reasons.append(VerdictReason(metric: "Hitch Rate", level: level,
                                         message: "Hitch time ratio was \(Formatting.number(rate)) ms/s."))
        }

        if capabilities.hasTimeProfiler {
            let cpu = metrics.mainThreadCPUPercent
            let level: HealthLevel = cpu > t.mainThreadCriticalPercent ? .critical : (cpu >= t.mainThreadWarningPercent ? .needsAttention : .healthy)
            reasons.append(VerdictReason(metric: "Main-Thread Saturation", level: level,
                                         message: "Main thread was busy \(Formatting.percent(cpu)) of the time."))
        }

        let level = reasons.map(\.level).max() ?? .healthy
        return HealthVerdict(level: level, reasons: reasons)
    }
}
