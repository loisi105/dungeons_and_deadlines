import AppIntents
import SwiftUI

/// Runs `AttackIntent` without opening the app. Only shown while the fight is on.
struct WidgetAttackButton: View {
    let entry: BossEntry

    var body: some View {
        if entry.state.isOngoing(at: entry.date) {
            Button(intent: AttackIntent()) {
                Label("Attack", systemImage: "bolt.fill")
                    .font(.caption.weight(.semibold))
            }
            .tint(.accent)
        }
    }
}
