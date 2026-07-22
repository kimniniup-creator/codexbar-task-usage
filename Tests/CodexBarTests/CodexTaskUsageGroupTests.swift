import CodexBarCore
import Foundation
import Testing

struct CodexTaskUsageGroupTests {
    @Test
    func `groups a controller task with its child tasks and sums local token estimates`() {
        let base = Date(timeIntervalSince1970: 1_000)
        let groups = CodexTaskUsageGroup.grouped(from: [
            self.session(id: "main", title: "Launch dashboard", parent: nil, date: base, tokens: 100),
            self.session(id: "child-a", title: "Build view", parent: "main", date: base.addingTimeInterval(10), tokens: 50),
            self.session(id: "child-b", title: "QA", parent: "main", date: base.addingTimeInterval(20), tokens: 25),
        ])

        #expect(groups.count == 1)
        #expect(groups[0].displayName == "Launch dashboard")
        #expect(groups[0].childTaskCount == 2)
        #expect(groups[0].totalTokens == 175)
        #expect(groups[0].sessions.map(\.displayName) == ["QA", "Build view", "Launch dashboard"])
    }

    @Test
    func `keeps an external parent private while grouping its visible child tasks`() {
        let base = Date(timeIntervalSince1970: 1_000)
        let groups = CodexTaskUsageGroup.grouped(from: [
            self.session(id: "child-a", title: "Research", parent: "outside-window", date: base, tokens: 10),
            self.session(id: "child-b", title: "Write", parent: "outside-window", date: base.addingTimeInterval(10), tokens: 20),
        ])

        #expect(groups.count == 1)
        #expect(groups[0].displayName == "Write")
        #expect(groups[0].childTaskCount == 2)
        #expect(groups[0].totalTokens == 30)
    }

    private func session(
        id: String,
        title: String,
        parent: String?,
        date: Date,
        tokens: Int) -> CostUsageSessionBreakdown
    {
        CostUsageSessionBreakdown(
            sessionID: id,
            title: title,
            parentSessionID: parent,
            lastActivity: date,
            inputTokens: tokens,
            cachedInputTokens: 0,
            outputTokens: 0,
            totalTokens: tokens,
            requestCount: 1,
            costUSD: nil,
            modelBreakdowns: [])
    }
}
