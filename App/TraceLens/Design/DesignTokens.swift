import AppKit
import SwiftUI
import TraceLensCore

// The app's shared visual language, defined once. Views use these instead of literal numbers and colours:
// spacing, corner radius, type ramp, card surface, the severity colour scale and the "Coming soon" style.
// Liquid Glass is reserved for the toolbar and floating controls; content sits on `.cardSurface()`.

/// Spacing steps on a 4pt grid.
enum Spacing {
    static let xxs: CGFloat = 2
    static let xs: CGFloat = 4
    static let s: CGFloat = 8
    static let m: CGFloat = 12
    static let l: CGFloat = 16
    static let xl: CGFloat = 24
    static let xxl: CGFloat = 32
}

/// Corner radii, smallest to largest.
enum Radius {
    /// Tier badges and other tiny tags.
    static let badge: CGFloat = 4
    /// Inline wells: stacks, code snippets, form groups.
    static let inset: CGFloat = 8
    /// Cards and tiles.
    static let card: CGFloat = 12
    /// Large panels and drop targets.
    static let panel: CGFloat = 16
}

/// The type ramp, largest to smallest.
enum Typography {
    /// The Verdict word.
    static let display = Font.system(size: 28, weight: .bold)
    /// Big numbers on metric tiles.
    static let metric = Font.system(size: 26, weight: .semibold, design: .rounded).monospacedDigit()
    /// Pane and detail titles.
    static let title = Font.title3.weight(.semibold)
    /// Card and row titles.
    static let headline = Font.headline
    static let body = Font.body
    static let callout = Font.callout
    /// Small uppercase section labels ("IMPACT-RANKED FINDINGS").
    static let sectionLabel = Font.caption.weight(.semibold)
    static let caption = Font.caption
    /// Symbols, rule ids, stacks.
    static let code = Font.callout.monospaced()
    static let codeCaption = Font.caption.monospaced()
}

// MARK: - Severity scale

extension SeverityTone {
    /// Critical red, Severe orange, Warning yellow, Info grey; Positive green for a healthy Verdict.
    var color: Color {
        switch self {
        case .critical: .red
        case .severe: .orange
        case .warning: .yellow
        case .info: .gray
        case .positive: .green
        }
    }
}

extension IncidentSeverity {
    var color: Color { tone.color }
}

extension HealthLevel {
    var color: Color { tone.color }
}

extension FrameTier {
    var color: Color {
        switch self {
        case .app: .blue
        case .thirdParty: .purple
        case .system: .secondary
        case .unsymbolicated: .gray
        }
    }
}

// MARK: - Card surface

extension Color {
    /// The solid fill of a card: white on light, a lifted grey on dark.
    static let cardSurface = Color(nsColor: NSColor(name: "cardSurface") { appearance in
        appearance.bestMatch(from: [.darkAqua, .aqua]) == .darkAqua
            ? NSColor(white: 0.17, alpha: 1) : NSColor.white
    })
    /// The hairline around a card.
    static let cardStroke = Color(nsColor: .separatorColor)
}

private struct CardSurface: ViewModifier {
    var radius: CGFloat
    var padding: CGFloat?
    @Environment(\.colorScheme) private var colorScheme

    func body(content: Content) -> some View {
        content
            .padding(padding ?? 0)
            .background(Color.cardSurface, in: .rect(cornerRadius: radius))
            .overlay(RoundedRectangle(cornerRadius: radius).strokeBorder(Color.cardStroke.opacity(0.6), lineWidth: 0.5))
            .shadow(color: .black.opacity(colorScheme == .dark ? 0.35 : 0.08), radius: 2, y: 1)
    }
}

extension View {
    /// Puts content on a solid, subtly raised card. Pass `padding` to inset the content inside the card.
    func cardSurface(radius: CGFloat = Radius.card, padding: CGFloat? = nil) -> some View {
        modifier(CardSurface(radius: radius, padding: padding))
    }
}

// MARK: - Coming soon

/// The one style for things that aren't built yet (SwiftUI, Concurrency, Compare): a muted capsule tag.
struct ComingSoonBadge: View {
    var body: some View {
        Text("COMING SOON")
            .font(.system(size: 9, weight: .bold))
            .tracking(0.4)
            .padding(.horizontal, Spacing.xs + 1)
            .padding(.vertical, Spacing.xxs)
            .foregroundStyle(.secondary)
            .background(.quaternary, in: .capsule)
            .fixedSize()
    }
}

extension View {
    /// Mutes the content and adds the "Coming soon" tag after it, for rows and tiles of unbuilt features.
    func comingSoon() -> some View {
        HStack(spacing: Spacing.s) {
            self.foregroundStyle(.secondary)
            Spacer(minLength: 0)
            ComingSoonBadge()
        }
    }
}
