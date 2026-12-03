import SwiftUI

struct CircularBossWidgetView: View {
    let state: BossState

    var body: some View {
        Gauge(value: state.fraction) {
            Image(systemName: "flame.fill")
        } currentValueLabel: {
            Text(state.hp / 10, format: .number)
        }
        .gaugeStyle(.accessoryCircular)
    }
}
