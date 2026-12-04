import Foundation

struct IslandCalendarLink {
    private var ready = false
    private var pending = false

    mutating func receive(_ urls: [URL]) -> Bool {
        guard urls.contains(where: { $0.absoluteString == "ilot://island/calendar" }) else { return false }
        if ready { return true }
        pending = true
        return false
    }

    mutating func finishLaunching() -> Bool {
        ready = true
        defer { pending = false }
        return pending
    }
}
