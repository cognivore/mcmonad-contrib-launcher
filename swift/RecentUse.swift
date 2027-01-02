import MCWindowModel

/// Most-recently-used ordering for everything the launcher lists: windows
/// (touched on every focus change and on every pick), apps and builtin
/// commands (touched when run from the launcher). A monotonic tick, not a
/// clock, so two touches in the same millisecond still order. Memory only;
/// nothing here is persisted.
@MainActor
final class RecentUse {
    enum Key: Hashable {
        case window(WindowTarget), app(String), timer, screenshot, whatsUp
    }

    private var stamps: [Key: UInt64] = [:]
    private var tick: UInt64 = 0

    func touch(_ key: Key) {
        tick &+= 1
        stamps[key] = tick
    }

    /// Zero for something never used; higher is more recent.
    func stamp(_ key: Key?) -> UInt64 { key.flatMap { stamps[$0] } ?? 0 }
}
