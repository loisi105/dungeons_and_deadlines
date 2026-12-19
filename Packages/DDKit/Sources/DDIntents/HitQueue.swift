import Foundation
import Observation
import DDPersistence

/// Your own hits that the Boss screen hasn't shown yet, oldest first. `GameActions` adds every
/// one, wherever the action came from; the Boss screen removes it once the attack has landed.
/// Stored, so a hit from a widget or Siri still plays if the app was killed in between.
@MainActor
@Observable
public final class HitQueue {
    public static let shared = HitQueue()

    /// One attack to show. Normally `id` is the recorded attack's ID. A completion that records
    /// no damage (a reopened task, the daily cap) still plays: it has its own ID and the raid.
    public struct Entry: Equatable, Sendable {
        public let id: UUID
        public let harmlessRaidID: UUID?

        var stored: String { [id, harmlessRaidID].compactMap { $0?.uuidString }.joined(separator: "@") }

        init(id: UUID, harmlessRaidID: UUID? = nil) {
            self.id = id
            self.harmlessRaidID = harmlessRaidID
        }

        init?(stored: String) {
            let parts = stored.split(separator: "@").map { UUID(uuidString: String($0)) }
            guard let first = parts.first, let id = first else { return nil }
            self.init(id: id, harmlessRaidID: parts.count > 1 ? parts[1] : nil)
        }
    }

    /// Under `settings.`, so UI tests start with an empty queue.
    private static let key = "settings.unseenHits"
    /// Old hits drop out, so a long absence doesn't replay for ages.
    private static let limit = 10

    public private(set) var entries: [Entry]
    public var ids: [UUID] { entries.map(\.id) }

    init() {
        entries = (AppGroup.defaults.stringArray(forKey: Self.key) ?? []).compactMap(Entry.init(stored:))
    }

    func add(_ id: UUID) {
        add(Entry(id: id))
    }

    func addHarmless(raidID: UUID) {
        add(Entry(id: UUID(), harmlessRaidID: raidID))
    }

    private func add(_ entry: Entry) {
        entries = Array((entries + [entry]).suffix(Self.limit))
        save()
    }

    public func remove(_ id: UUID) {
        entries.removeAll { $0.id == id }
        save()
    }

    func clear() {
        entries = []
        save()
    }

    private func save() {
        AppGroup.defaults.set(entries.map(\.stored), forKey: Self.key)
    }
}
