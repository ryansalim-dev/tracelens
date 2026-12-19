import SwiftUI
import TraceLensCore

/// The thin coloured bar that leads a Finding or Hang row.
struct SeverityBar: View {
    let color: Color

    var body: some View {
        RoundedRectangle(cornerRadius: Radius.bar)
            .fill(color)
            .frame(width: 4, height: 30)
    }
}

/// A list row led by a severity bar: the shared layout of Findings and Hangs rows.
struct SeverityBarRow<Content: View>: View {
    let color: Color
    @ViewBuilder let content: Content

    var body: some View {
        HStack(spacing: Spacing.sm) {
            SeverityBar(color: color)
            content
        }
        .padding(.vertical, Spacing.xs)
    }
}

/// "CRITICAL", "SEVERE", …: a severity as a small tinted capsule.
struct SeverityPill: View {
    let severity: IncidentSeverity

    var body: some View {
        Text(severity.displayName.uppercased())
            .font(Typography.pill)
            .padding(.horizontal, Spacing.xsm)
            .padding(.vertical, Spacing.xxs)
            .background(severity.color.pillFill, in: .capsule)
            .foregroundStyle(severity.foreground)
    }
}
