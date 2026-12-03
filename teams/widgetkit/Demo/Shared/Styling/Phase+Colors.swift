import SwiftUI

// Colors from Dungeons & Deadlines.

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

    /// Phase colors with at least 3:1 contrast against the HP bar track in both modes.
    var tint: Color {
        switch self {
        case .calm: Color(light: Color(red: 0.07, green: 0.39, blue: 0.15), dark: Color(red: 0.29, green: 0.87, blue: 0.50))
        case .angry: Color(light: Color(red: 0.49, green: 0.32, blue: 0.00), dark: Color(red: 0.98, green: 0.80, blue: 0.08))
        case .enraged: Color(light: Color(red: 0.64, green: 0.19, blue: 0.03), dark: Color(red: 0.98, green: 0.57, blue: 0.24))
        case .berserk: Color(light: Color(red: 0.64, green: 0.08, blue: 0.08), dark: Color(red: 0.97, green: 0.44, blue: 0.44))
        }
    }
}
