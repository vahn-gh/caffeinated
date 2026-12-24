import Foundation

enum SleepAssertion: String, CaseIterable {
    case display = "-d"
    case idleSystem = "-i"
    case idleDisk = "-m"
    case systemOnAC = "-s"
}

struct AwakeSessionOptions {
    var assertions: Set<SleepAssertion> = [.display, .idleSystem, .systemOnAC]
    var limitsDuration = false
    var durationMinutes = ""

    static func loadSettings(from defaults: UserDefaults = .standard) -> Self {
        guard let flags = defaults.stringArray(forKey: "sleepAssertions") else { return Self() }

        return Self(assertions: Set(flags.compactMap(SleepAssertion.init(rawValue:))))
    }

    func saveSettings(to defaults: UserDefaults = .standard) {
        defaults.set(assertions.map(\.rawValue), forKey: "sleepAssertions")
    }

    var arguments: [String]? {
        let flags = SleepAssertion.allCases.filter { assertions.contains($0) }.map(\.rawValue)

        guard !flags.isEmpty else { return nil }

        guard limitsDuration else { return flags }

        guard let minutes = UInt32(durationMinutes), minutes > 0 else { return nil }

        let (seconds, overflow) = minutes.multipliedReportingOverflow(by: 60)

        return overflow ? nil : flags + ["-t", String(seconds)]
    }
}
