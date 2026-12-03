import Foundation

extension BossState {
    private static let key = "boss"

    /// App and widget are separate processes. The App Group gives both the same `UserDefaults`.
    private static var defaults: UserDefaults {
        UserDefaults(suiteName: "group.at.fhooe.sail.widgetkitdemo") ?? .standard
    }

    /// The stored fight. Starts and saves a new one if there is none.
    static func load() -> BossState {
        if let data = defaults.data(forKey: key),
           let state = try? JSONDecoder().decode(BossState.self, from: data) {
            return state
        }
        let state = BossState.newFight(at: .now)
        state.save()
        return state
    }

    func save() {
        guard let data = try? JSONEncoder().encode(self) else { return }
        Self.defaults.set(data, forKey: Self.key)
    }
}
