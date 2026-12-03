import SwiftUI
import WidgetKit

/// Picks the layout for the widget family.
struct BossWidgetView: View {
    let entry: BossEntry
    @Environment(\.widgetFamily) private var family

    var body: some View {
        Group {
            switch family {
            case .systemMedium: MediumBossWidgetView(entry: entry)
            case .accessoryCircular: CircularBossWidgetView(state: entry.state)
            default: SmallBossWidgetView(entry: entry)
            }
        }
        .containerBackground(for: .widget) {
            Color(.widgetBackground)
        }
    }
}
