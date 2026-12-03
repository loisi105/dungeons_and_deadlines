import AppIntents

/// Runs when someone taps "Attack" in the widget. The app does not need to be open.
struct AttackIntent: AppIntent {
    static let title: LocalizedStringResource = "Attack Boss"

    func perform() async throws -> some IntentResult {
        var state = BossState.load()
        state.attack(at: .now)
        state.save()
        return .result()
    }
}
