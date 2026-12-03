import SwiftUI

/// Dragon, health, phase and time left.
struct FightStatusView: View {
    let state: BossState
    let date: Date

    var body: some View {
        VStack(spacing: 12) {
            BossArtView(state: state, date: date)
                .frame(maxWidth: 320, maxHeight: 320)
            Text(BossState.name)
                .font(.largeTitle.bold())
            ProgressView(value: state.fraction) {
                Text("\(state.hp) of \(BossState.maxHP) HP")
                    .monospacedDigit()
            }
            .tint(state.phase(at: date).tint)
            Text(state.phase(at: date).title)
                .font(.title2)
            BossStatusText(state: state, date: date)
                .foregroundStyle(.secondary)
                .monospacedDigit()
        }
        .multilineTextAlignment(.center)
        .frame(maxHeight: .infinity)
    }
}
