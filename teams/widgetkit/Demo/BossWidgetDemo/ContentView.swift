import SwiftUI
import WidgetKit

struct ContentView: View {
    @State private var state = BossState.load()
    @Environment(\.scenePhase) private var scenePhase

    var body: some View {
        TimelineView(.periodic(from: .now, by: 1)) { context in
            let now = context.date
            VStack(spacing: 16) {
                BossArtView(state: state, date: now)
                    .frame(maxHeight: 240)
                Text("Deadline Dragon").font(.largeTitle.bold())
                ProgressView(value: state.fraction) { Text(verbatim: "HP \(state.hp) / \(BossState.maxHP)") }
                    .tint(state.phase(at: now).tint)
                Text(status(at: now)).font(.headline)

                GlassEffectContainer(spacing: 12) {
                    HStack(spacing: 12) {
                        Button("Attack") { change { $0.attack(at: .now) } }
                            .buttonStyle(.glassProminent)
                        Button("Skip ahead") { change { $0.skipToNextPhase(at: .now) } }
                            .buttonStyle(.glass)
                        Button("Reset") { change { $0 = BossState(hp: BossState.maxHP, startedAt: .now) } }
                            .buttonStyle(.glass)
                    }
                }
                .controlSize(.large)

                Spacer()
                Text("Add the Boss widget to your Home Screen.")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
            }
            .padding()
        }
        .onChange(of: scenePhase) { _, newPhase in
            if newPhase == .active { state = BossState.load() }
        }
    }

    private func status(at now: Date) -> String {
        if state.hp <= 0 { return "Victory" }
        guard state.isOngoing(at: now) else { return "Deadline passed" }
        let left = Int(state.deadline.timeIntervalSince(now))
        return "\(state.phase(at: now).title) · \(left / 60):\(String(format: "%02d", left % 60)) left"
    }

    private func change(_ edit: (inout BossState) -> Void) {
        edit(&state)
        state.save()
        WidgetCenter.shared.reloadAllTimelines()
    }
}
