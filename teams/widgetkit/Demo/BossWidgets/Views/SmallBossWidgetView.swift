import SwiftUI

struct SmallBossWidgetView: View {
    let entry: BossEntry

    var body: some View {
        VStack(spacing: 4) {
            BossArtView(state: entry.state, date: entry.date)
                .frame(maxWidth: .infinity, maxHeight: .infinity)
            WidgetHPBar(entry: entry)
            BossStatusText(state: entry.state, date: entry.date)
                .font(.caption2)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
                .lineLimit(1)
            WidgetAttackButton(entry: entry)
        }
    }
}
