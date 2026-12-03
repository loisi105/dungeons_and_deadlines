import Foundation

/// Boss phases, driven by the share of time left until the deadline.
enum Phase: Int, CaseIterable {
    case calm = 1, angry, enraged, berserk

    /// Phase starts when the share of time left drops to or below this value.
    var threshold: Double {
        switch self {
        case .calm: 1.0
        case .angry: 0.5
        case .enraged: 0.25
        case .berserk: 0.10
        }
    }

    var title: LocalizedStringResource {
        switch self {
        case .calm: "Calm"
        case .angry: "Angry"
        case .enraged: "Enraged"
        case .berserk: "Berserk"
        }
    }
}
