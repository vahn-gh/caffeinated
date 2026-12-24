import Foundation
import Testing

@testable import Caffeinated

struct AwakeSessionOptionsTests {
    @Test func defaultsToDisplayAndSystemAssertionsWithoutTimeout() {
        #expect(AwakeSessionOptions().arguments == ["-d", "-i", "-s"])
    }

    @Test func savesOnlySelectedAssertionsBetweenLaunches() throws {
        let suite = UUID().uuidString
        let defaults = try #require(UserDefaults(suiteName: suite))
        defer { defaults.removePersistentDomain(forName: suite) }

        let options = AwakeSessionOptions(
            assertions: [.idleDisk], limitsDuration: true, durationMinutes: "2"
        )
        options.saveSettings(to: defaults)
        #expect(AwakeSessionOptions.loadSettings(from: defaults).arguments == ["-m"])
    }

    @Test func mapsEachSelectedAssertionToItsFlag() {
        let options = AwakeSessionOptions(assertions: [.systemOnAC, .idleDisk, .display])
        #expect(options.arguments == ["-d", "-m", "-s"])
    }

    @Test func requiresAtLeastOneAssertion() {
        #expect(AwakeSessionOptions(assertions: []).arguments == nil)
    }

    @Test func convertsOptInDurationToSeconds() {
        let options = AwakeSessionOptions(limitsDuration: true, durationMinutes: "2")
        #expect(options.arguments == ["-d", "-i", "-s", "-t", "120"])
    }

    @Test func ignoresDurationWhenLimitIsOff() {
        let options = AwakeSessionOptions(durationMinutes: "2")
        #expect(options.arguments == ["-d", "-i", "-s"])
    }

    @Test(arguments: ["", "0", "-1", "1.5", "abc", "71582789"])
    func rejectsInvalidDuration(_ minutes: String) {
        let options = AwakeSessionOptions(limitsDuration: true, durationMinutes: minutes)
        #expect(options.arguments == nil)
    }
}
