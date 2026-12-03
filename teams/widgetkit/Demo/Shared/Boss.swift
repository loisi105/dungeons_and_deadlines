import AppIntents
import Foundation

/// Boss phases, driven by the share of time left until the deadline.
enum Phase: Int, CaseIterable {
    case calm = 1, angry, enraged, berserk

    /// A phase starts when the share of time left drops to or below this value.
    var threshold: Double {
        switch self {
        case .calm: 1.0
        case .angry: 0.5
        case .enraged: 0.25
        case .berserk: 0.10
        }
    }

    var title: String {
        switch self {
        case .calm: "Calm"
        case .angry: "Angry"
        case .enraged: "Enraged"
        case .berserk: "Berserk"
        }
    }

    func startDate(start: Date, deadline: Date) -> Date {
        let total = deadline.timeIntervalSince(start)
        return deadline.addingTimeInterval(-total * threshold)
    }
}

/// The whole fight: HP and when it started. Everything else is derived.
struct BossState: Codable {
    static let maxHP = 1000
    static let damage = 100
    static let duration: TimeInterval = 60 * 60

    var hp: Int
    var startedAt: Date

    var deadline: Date { startedAt.addingTimeInterval(Self.duration) }
    var fraction: Double { Double(hp) / Double(Self.maxHP) }

    func isOngoing(at date: Date) -> Bool { hp > 0 && date < deadline }

    func phase(at date: Date) -> Phase {
        Phase.allCases.last { $0.startDate(start: startedAt, deadline: deadline) <= date } ?? .calm
    }

    mutating func attack(at date: Date) {
        guard isOngoing(at: date) else { return }
        hp = max(0, hp - Self.damage)
    }

    /// `date`, then every later phase start and the deadline. Only `[date]` when the fight is over.
    func timelineDates(after date: Date) -> [Date] {
        guard isOngoing(at: date) else { return [date] }
        let phaseStarts = Phase.allCases.map { $0.startDate(start: startedAt, deadline: deadline) }
        return [date] + (phaseStarts + [deadline]).filter { $0 > date }.sorted()
    }

    /// Moves the fight forward in time until the next phase (or the deadline) starts.
    mutating func skipToNextPhase(at date: Date) {
        let dates = timelineDates(after: date)
        guard dates.count > 1 else { return }
        startedAt = startedAt.addingTimeInterval(-dates[1].timeIntervalSince(date))
    }
}

// MARK: - Storage

extension BossState {
    static let appGroup = "group.at.fhooe.sail.widgetkitdemo"
    private static let key = "boss"
    private static var defaults: UserDefaults { UserDefaults(suiteName: appGroup) ?? .standard }

    /// The stored fight. Creates and saves a fresh one if nothing readable is stored.
    static func load() -> BossState {
        if let data = defaults.data(forKey: key),
           let state = try? JSONDecoder().decode(BossState.self, from: data) {
            return state
        }
        let state = BossState(hp: maxHP, startedAt: .now)
        state.save()
        return state
    }

    func save() {
        guard let data = try? JSONEncoder().encode(self) else { return }
        Self.defaults.set(data, forKey: Self.key)
    }
}

// MARK: - Intent

/// Runs in the widget extension when the widget's Attack button is tapped.
struct AttackIntent: AppIntent {
    static let title: LocalizedStringResource = "Attack Boss"

    func perform() async throws -> some IntentResult {
        var state = BossState.load()
        state.attack(at: .now)
        state.save()
        return .result()
    }
}
