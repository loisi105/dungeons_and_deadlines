import SwiftUI
import WidgetKit

extension Color {
    /// `Color(hex: 0xRRGGBB)`.
    init(hex: UInt32, opacity: Double = 1) {
        self.init(
            .sRGB,
            red: Double((hex >> 16) & 0xFF) / 255,
            green: Double((hex >> 8) & 0xFF) / 255,
            blue: Double(hex & 0xFF) / 255,
            opacity: opacity
        )
    }

    /// A color with separate light and dark values.
    init(light: Color, dark: Color) {
        self.init(uiColor: UIColor { traits in
            traits.userInterfaceStyle == .dark ? UIColor(dark) : UIColor(light)
        })
    }
}

extension Phase {
    /// Eye glow: calm gold to furious red.
    var eyeColor: Color {
        switch self {
        case .calm: Color(hex: 0xFFD24A)
        case .angry: Color(hex: 0xF59E0B)
        case .enraged: Color(hex: 0xF97316)
        case .berserk: Color(hex: 0xE0342F)
        }
    }

    /// Phase colors with enough contrast against the HP bar track in both modes.
    var tint: Color {
        switch self {
        case .calm: Color(light: Color(red: 0.07, green: 0.39, blue: 0.15), dark: Color(red: 0.29, green: 0.87, blue: 0.50))
        case .angry: Color(light: Color(red: 0.49, green: 0.32, blue: 0.00), dark: Color(red: 0.98, green: 0.80, blue: 0.08))
        case .enraged: Color(light: Color(red: 0.64, green: 0.19, blue: 0.03), dark: Color(red: 0.98, green: 0.57, blue: 0.24))
        case .berserk: Color(light: Color(red: 0.64, green: 0.08, blue: 0.08), dark: Color(red: 0.97, green: 0.44, blue: 0.44))
        }
    }
}

/// The boss as an image rather than a `Canvas`: in tinted and clear Home Screens a
/// desaturated image keeps its detail, where a drawing turns into a flat silhouette.
struct BossArtView: View {
    let state: BossState
    let date: Date

    var body: some View {
        let defeated = state.hp <= 0
        if let image = BossArt.dragon.cgImage(eyeColor: defeated ? nil : state.phase(at: date).eyeColor) {
            Image(decorative: image, scale: 1)
                .resizable()
                .interpolation(.none)
                .widgetAccentedRenderingMode(.desaturated)
                .aspectRatio(contentMode: .fit)
                .grayscale(defeated ? 1 : 0)
        }
    }
}

enum BossArt {
    static let dragon = paintDragon()

    /// Angry eyes: white, a glowing iris, a slanted brow.
    static func angryEyes(_ p: inout PixelPainter, x: Int, y: Int, size: Int = 4) {
        let white = p.flat(Palette.white), eye = p.eye(), ink = p.flat(Palette.black)
        p.rect(x, y, x + size, y + size - 1, white, mirror: true)
        p.rect(x + size / 2, y + 1, x + size - 1, y + size - 1, eye, mirror: true)
        for i in 0...size { p.pixel(x - 1 + i, y - 2 - (size - i) / 2, ink, mirror: true) }
    }

    static func fangs(_ p: inout PixelPainter, from x0: Int, to x1: Int, y: Int, every: Int = 3) {
        let tooth = p.flat(0xFFFBEA)
        var x = x0
        while x <= x1 {
            p.pixel(x, y, tooth)
            p.pixel(x, y + 1, tooth)
            x += every
        }
    }

    static func paintDragon() -> PixelArt {
        var p = PixelPainter()
        _ = p.eye() // registers the glowing eye color
        let wing = p.material(Palette.ember), body = p.material(Palette.moss)
        let belly = p.material(Palette.bone), horn = p.material(Palette.gold)
        p.polygon([(4, 12), (20, 26), (16, 44), (8, 40), (2, 30)], wing, mirror: true)
        p.ellipse(32, 54, 15, 10, body)
        p.ellipse(32, 56, 8, 7, belly)
        p.ellipse(32, 28, 17, 15, body)
        p.polygon([(18, 18), (14, 2), (24, 14)], horn, mirror: true)
        p.ellipse(32, 38, 12, 7, belly)
        let mouth = p.flat(Palette.mouth)
        p.rect(24, 39, 39, 41, mouth)
        fangs(&p, from: 25, to: 38, y: 39)
        angryEyes(&p, x: 21, y: 25)
        let nostril = p.flat(Palette.black)
        p.pixel(29, 34, nostril, mirror: true)
        return p.render()
    }
}
