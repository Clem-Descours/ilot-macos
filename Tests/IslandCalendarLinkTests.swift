import Foundation

enum IslandCalendarLinkTests {
    static func run(_ suite: TestSuite) {
        let calendar = URL(string: "ilot://island/calendar")!
        let unrelated = ["https://island/calendar", "ilot://island/music", "ilot://island/calendar?toggle=1",
                         "ilot://elsewhere/calendar", "ilot://user@island/calendar", "ilot://island/calendar#fragment"]
            .map { URL(string: $0)! }
        var warm = IslandCalendarLink()
        suite.expect(!warm.receive(unrelated) && !warm.finishLaunching(), "an unrelated link never opens anything")
        suite.expect(warm.receive([calendar]), "the link opens the calendar in a running instance")
        suite.expect(warm.receive([calendar]), "a second link still requests the calendar, not a toggle")
        suite.expect(!warm.receive(unrelated), "unknown commands and parameters are ignored after launch")

        var cold = IslandCalendarLink()
        suite.expect(!cold.receive([calendar]) && !cold.receive([calendar]), "cold deliveries wait for feature startup")
        suite.expect(!cold.receive(unrelated), "unrelated deliveries do not replace the queued link")
        suite.expect(cold.finishLaunching() && !cold.finishLaunching(), "cold deliveries drain once")
    }
}
