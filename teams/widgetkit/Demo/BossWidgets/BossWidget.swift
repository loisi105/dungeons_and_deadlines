import AppIntents
import SwiftUI
import WidgetKit

struct BossEntry: TimelineEntry {
    let date: Date
    let state: BossState
}

/// One entry now, one per upcoming phase, one at the deadline.
struct BossProvider: TimelineProvider {
    func placeholder(in context: Context) -> BossEntry {
        BossEntry(date: .now, state: BossState(hp: BossState.maxHP, startedAt: .now))
    }

    func getSnapshot(in context: Context, completion: @escaping (BossEntry) -> Void) {
        completion(BossEntry(date: .now, state: BossState.load()))
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<BossEntry>) -> Void) {
        let state = BossState.load()
        let entries = state.timelineDates(after: .now).map { BossEntry(date: $0, state: state) }
        let ongoing = state.isOngoing(at: .now)
        completion(Timeline(entries: entries, policy: ongoing ? .atEnd : .never))
    }
}

struct BossWidget: Widget {
    var body: some WidgetConfiguration {
        StaticConfiguration(kind: "BossWidget", provider: BossProvider()) { entry in
            BossWidgetView(entry: entry)
        }
        .configurationDisplayName("Boss")
        .description("A dragon with a deadline. Attack it from your Home Screen.")
        .supportedFamilies([.systemSmall, .systemMedium, .accessoryCircular])
    }
}

struct BossWidgetView: View {
    let entry: BossEntry
    @Environment(\.widgetFamily) private var family

    var body: some View {
        Group {
            switch family {
            case .systemMedium: MediumView(entry: entry)
            case .accessoryCircular: CircularView(entry: entry)
            default: SmallView(entry: entry)
            }
        }
        .containerBackground(for: .widget) { Color.clear }
    }
}

/// "Victory" at 0 HP, the countdown while ongoing, else "Deadline passed". Evaluated at `entry.date`.
struct StatusLine: View {
    let entry: BossEntry

    var body: some View {
        if entry.state.hp <= 0 {
            Text("Victory")
        } else if entry.state.isOngoing(at: entry.date) {
            Text(entry.state.deadline, style: .relative)
        } else {
            Text("Deadline passed")
        }
    }
}

struct AttackButton: View {
    let entry: BossEntry
    @Environment(\.widgetRenderingMode) private var renderingMode

    var body: some View {
        if entry.state.isOngoing(at: entry.date) {
            // In tinted and clear modes a prominent button turns solid white and hides its label.
            if renderingMode == .fullColor {
                button.buttonStyle(.borderedProminent)
            } else {
                button.buttonStyle(.bordered)
            }
        }
    }

    private var button: some View {
        Button(intent: AttackIntent()) {
            Text("Attack").font(.caption.weight(.bold)).frame(maxWidth: .infinity)
        }
        .tint(entry.state.phase(at: entry.date).tint)
    }
}

struct SmallView: View {
    let entry: BossEntry

    var body: some View {
        VStack(spacing: 4) {
            BossArtView(state: entry.state, date: entry.date)
            ProgressView(value: entry.state.fraction)
                .tint(entry.state.phase(at: entry.date).tint)
                .widgetAccentable()
            StatusLine(entry: entry)
                .font(.caption2)
                .foregroundStyle(.secondary)
                .lineLimit(1)
            AttackButton(entry: entry)
        }
    }
}

struct MediumView: View {
    let entry: BossEntry

    var body: some View {
        HStack(spacing: 12) {
            BossArtView(state: entry.state, date: entry.date)
            VStack(alignment: .leading, spacing: 6) {
                Text("Deadline Dragon")
                    .font(.headline)
                    .widgetAccentable()
                Text(entry.state.phase(at: entry.date).title)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                ProgressView(value: entry.state.fraction)
                    .tint(entry.state.phase(at: entry.date).tint)
                    .widgetAccentable()
                StatusLine(entry: entry)
                    .font(.caption)
                    .foregroundStyle(.secondary)
                AttackButton(entry: entry)
            }
        }
    }
}

struct CircularView: View {
    let entry: BossEntry

    var body: some View {
        Gauge(value: entry.state.fraction) {
            Text("HP")
        }
        .gaugeStyle(.accessoryCircularCapacity)
    }
}
