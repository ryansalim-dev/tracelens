import SwiftUI

/// The one prominent action of a pane (e.g. Copy Agent Prompt): a solid accent fill.
/// Solid rather than glass so it reads as primary on a card, and so `--snapshot` captures its colour.
struct PrimaryActionButtonStyle: ButtonStyle {
    var tint: Color = .accentColor
    @Environment(\.isEnabled) private var isEnabled

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(Typography.callout.weight(.semibold))
            .foregroundStyle(.white)
            .padding(.horizontal, Spacing.m)
            .padding(.vertical, Spacing.xsm)
            .background(tint.opacity(configuration.isPressed ? 0.8 : 1), in: .rect(cornerRadius: Radius.inset))
            .opacity(isEnabled ? 1 : 0.5)
    }
}

extension ButtonStyle where Self == PrimaryActionButtonStyle {
    static var primaryAction: PrimaryActionButtonStyle { PrimaryActionButtonStyle() }
    /// The primary action in another colour, e.g. red for Start Recording.
    static func primaryAction(tint: Color) -> PrimaryActionButtonStyle { PrimaryActionButtonStyle(tint: tint) }
}
