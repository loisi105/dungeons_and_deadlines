import SwiftUI
import WidgetKit

struct BossWidget: Widget {
    var body: some WidgetConfiguration {
        StaticConfiguration(kind: "at.fhooe.sail.widgetkitdemo.boss", provider: BossTimelineProvider()) { entry in
            BossWidgetView(entry: entry)
        }
        .configurationDisplayName("Boss")
        .description("Your boss's health, phase and deadline.")
        .supportedFamilies([.systemSmall, .systemMedium, .accessoryCircular])
    }
}

#Preview("Small", as: .systemSmall) { BossWidget() } timeline: {
    BossEntry(date: .now, state: BossState(hp: 700, startedAt: .now))
}
#Preview("Medium", as: .systemMedium) { BossWidget() } timeline: {
    BossEntry(date: .now, state: BossState(hp: 700, startedAt: .now))
}
#Preview("Circular", as: .accessoryCircular) { BossWidget() } timeline: {
    BossEntry(date: .now, state: BossState(hp: 700, startedAt: .now))
}
