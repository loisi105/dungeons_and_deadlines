import SwiftUI
import WidgetKit

struct WidgetHPBar: View {
    let entry: BossEntry

    var body: some View {
        ProgressView(value: entry.state.fraction)
            .tint(entry.state.phase(at: entry.date).tint)
            .widgetAccentable()
            .accessibilityLabel("Health")
    }
}
