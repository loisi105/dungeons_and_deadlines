import Foundation

/// The one fight that app and widget share.
struct BossState: Codable {
    static let name: LocalizedStringResource = "Exam Dragon"
    static let maxHP = 1000
    private static let duration: TimeInterval = 60 * 60
    private static let damage = 100

    var hp: Int
    var startedAt: Date

    /// A full-health dragon whose deadline starts running at `date`.
    static func newFight(at date: Date) -> BossState {
        BossState(hp: maxHP, startedAt: date)
    }

    var deadline: Date { startedAt.addingTimeInterval(Self.duration) }
    var fraction: Double { Double(hp) / Double(Self.maxHP) }

    func isOngoing(at date: Date) -> Bool {
        hp > 0 && date < deadline
    }

    /// The highest phase that has started by `date`.
    func phase(at date: Date) -> Phase {
        Phase.allCases.last { startDate(of: $0) <= date } ?? .calm
    }

    mutating func attack(at date: Date) {
        guard isOngoing(at: date) else { return }
        hp = max(hp - Self.damage, 0)
    }

    /// `now` and every later moment the boss looks different: the next phase starts and the deadline.
    func timelineDates(after now: Date) -> [Date] {
        guard isOngoing(at: now) else { return [now] }
        let later = (Phase.allCases.map(startDate(of:)) + [deadline]).filter { $0 > now }
        return [now] + later
    }

    /// Demo shortcut: moves the fight back in time so that the next change happens now.
    mutating func skipToNextPhase(at now: Date) {
        let dates = timelineDates(after: now)
        guard dates.count > 1 else { return }
        startedAt = startedAt.addingTimeInterval(-dates[1].timeIntervalSince(now))
    }

    private func startDate(of phase: Phase) -> Date {
        deadline.addingTimeInterval(-Self.duration * phase.threshold)
    }
}
