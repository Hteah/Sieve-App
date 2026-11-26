import AppKit
import SwiftUI

/// The loop control used by the list's filter bar and the editor transport, so both read the
/// same way. Off: a quiet chip. On: a solid pill in the theme's loop colour (`loopMarker`,
/// `palette.unsaved`), lettered black or white to suit it. Not the accent: a theme's accent
/// can be near-white, which hid white lettering.
struct LoopChip: View {
    var isOn: Bool
    var systemImage: String = "repeat"
    /// Shown beside the glyph; nil = glyph only.
    var label: String?
    var height: CGFloat = 20
    var action: () -> Void
    @Environment(\.palette) private var palette

    var body: some View {
        Button(action: action) {
            HStack(spacing: 4) {
                Image(systemName: systemImage)
                    .fontWeight(isOn ? .bold : .regular)
                if let label {
                    Text(label).font(.caption2.weight(isOn ? .bold : .regular))
                }
            }
            .foregroundStyle(isOn ? Self.ink(on: palette.unsaved) : Color.primary)
            .padding(.horizontal, 7)
            .frame(height: height)
            .background(isOn ? AnyShapeStyle(palette.unsaved) : AnyShapeStyle(Color.primary.opacity(0.10)),
                        in: RoundedRectangle(cornerRadius: 5))
            .contentShape(RoundedRectangle(cornerRadius: 5))
        }
        .buttonStyle(.plain)
    }

    /// Black or white, whichever reads on `fill`.
    static func ink(on fill: Color) -> Color {
        guard let c = NSColor(fill).usingColorSpace(.sRGB) else { return .white }
        let luminance = 0.2126 * c.redComponent + 0.7152 * c.greenComponent + 0.0722 * c.blueComponent
        return luminance > 0.55 ? .black : .white
    }
}
