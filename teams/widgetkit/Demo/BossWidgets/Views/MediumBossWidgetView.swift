import SwiftUI
import WidgetKit

struct MediumBossWidgetView: View {
    let entry: BossEntry

    var body: some View {
        HStack(spacing: 14) {
            BossArtView(state: entry.state, date: entry.date)
            VStack(alignment: .leading, spacing: 4) {
                Text(BossState.name)
                    .font(.headline)
                    .widgetAccentable()
                Text(entry.state.phase(at: entry.date).title)
                    .font(.subheadline)
                WidgetHPBar(entry: entry)
                BossStatusText(state: entry.state, date: entry.date)
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .lineLimit(1)
                WidgetAttackButton(entry: entry)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
        }
    }
}
