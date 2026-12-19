/// The one severity colour scale the whole UI uses: Critical red, Severe orange, Warning yellow, Info grey,
/// plus Positive (green) for a healthy Verdict. The app maps each tone to a colour once, in its design tokens.
public enum SeverityTone: Sendable, Hashable, CaseIterable {
    case critical
    case severe
    case warning
    case info
    case positive
}

extension IncidentSeverity {
    public var tone: SeverityTone {
        switch self {
        case .critical: .critical
        case .severe: .severe
        case .warning: .warning
        case .info: .info
        }
    }
}

extension HealthLevel {
    /// A Verdict sits on the same scale: Critical is red, Needs Attention orange, Healthy green.
    public var tone: SeverityTone {
        switch self {
        case .critical: .critical
        case .needsAttention: .severe
        case .healthy: .positive
        }
    }
}
