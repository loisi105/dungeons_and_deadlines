import WidgetKit

struct BossTimelineProvider: TimelineProvider {
    func placeholder(in context: Context) -> BossEntry {
        BossEntry(date: .now, state: .newFight(at: .now))
    }

    func getSnapshot(in context: Context, completion: @escaping (BossEntry) -> Void) {
        completion(BossEntry(date: .now, state: .load()))
    }

    /// One entry now, one per upcoming phase and one at the deadline,
    /// so the dragon gets angrier on time even when the app isn't running.
    func getTimeline(in context: Context, completion: @escaping (Timeline<BossEntry>) -> Void) {
        let now = Date.now
        let state = BossState.load()
        let entries = state.timelineDates(after: now).map { BossEntry(date: $0, state: state) }
        completion(Timeline(entries: entries, policy: state.isOngoing(at: now) ? .atEnd : .never))
    }
}
