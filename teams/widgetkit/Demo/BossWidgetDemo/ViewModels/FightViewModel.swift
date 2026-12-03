import Observation
import WidgetKit

/// State and actions of the fight screen.
@MainActor
@Observable
final class FightViewModel {
    private(set) var state = BossState.load()

    /// Picks up changes made by the widget.
    func reload() {
        state = .load()
    }

    func attack() {
        change { $0.attack(at: .now) }
    }

    func skipAhead() {
        change { $0.skipToNextPhase(at: .now) }
    }

    func reset() {
        change { $0 = .newFight(at: .now) }
    }

    /// Every change is saved for the widget, which is then told to reload.
    private func change(_ edit: (inout BossState) -> Void) {
        var latest = BossState.load()
        edit(&latest)
        latest.save()
        state = latest
        WidgetCenter.shared.reloadAllTimelines()
    }
}
