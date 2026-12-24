import AppKit
import SwiftUI

struct AwakeSessionView: View {
    @ObservedObject var session: AwakeSession
    @Binding var options: AwakeSessionOptions
    @State private var showsSettings = false
    @FocusState private var durationIsFocused: Bool

    var body: some View {
        VStack(spacing: 14) {
            Text(showsSettings ? "Settings" : "Caffeinated")
                .font(.pixel(24))
                .fixedSize()

            if showsSettings {
                settingsPane
            } else {
                sessionPane
            }
        }
        .padding(18)
        .frame(width: 312)
        .background(Color.champagne)
        .foregroundStyle(Color.coffee)
        .tint(Color.peru)
        .buttonStyle(CoffeeButtonStyle())
        .toggleStyle(CoffeeToggleStyle())
        .environment(\.colorScheme, .light)
    }

    @ViewBuilder
    private var sessionPane: some View {
        VStack(spacing: 6) {
            Image(session.isActive ? .fullCup : .emptyCup)
                .interpolation(.none)
                .frame(width: 96, height: 96)
                .accessibilityHidden(true)
            statusView
                .font(.pixel(17))
        }

        VStack(alignment: .leading, spacing: 8) {
            Toggle("Limit duration", isOn: $options.limitsDuration)
                .font(.body.weight(.medium))

            if options.limitsDuration {
                HStack {
                    TextField("Minutes", text: $options.durationMinutes, prompt: Text("e.g. 30"))
                        .textFieldStyle(.plain)
                        .focused($durationIsFocused)
                        .padding(6)
                        .background(Color.champagne)
                        .border(Color.peru, width: durationIsFocused ? 2 : 1)
                    Text("minutes")
                }

                if options.arguments == nil {
                    Text("Enter a positive whole number of minutes.")
                        .font(.caption)
                }
            }
        }
        .padding(10)
        .background(Color.raffia)
        .disabled(session.isActive)

        let arguments = options.arguments
        Button {
            if session.isActive {
                session.stop()
            } else if let arguments {
                session.start(arguments: arguments)
            }
        } label: {
            Text(session.isActive ? "Stop" : "Caffeinate")
                .frame(maxWidth: .infinity)
        }
        .buttonStyle(CoffeeButtonStyle(primary: true))
        .disabled(session.isActive ? session.status == .stopping : arguments == nil)

        HStack(spacing: 12) {
            Button("Settings") { showsSettings = true }
            Spacer()
            Button("Quit") { NSApplication.shared.terminate(nil) }
        }
    }

    @ViewBuilder
    private var settingsPane: some View {
        Text("Choose at least one option for your next session.")
            .font(.callout)
            .multilineTextAlignment(.center)
            .fixedSize(horizontal: false, vertical: true)

        VStack(spacing: 16) {
            ForEach(SleepAssertion.allCases, id: \.self) { assertion in
                Toggle(isOn: selection(for: assertion)) {
                    VStack(alignment: .leading, spacing: 3) {
                        Text(assertion.title)
                            .font(.body.weight(.semibold))
                        Text(assertion.detail)
                            .font(.callout)
                    }
                    .fixedSize(horizontal: false, vertical: true)
                }
                .disabled(options.assertions == [assertion])
            }
        }
        .padding(12)
        .background(Color.raffia)

        Button {
            showsSettings = false
        } label: {
            Text("Done").frame(maxWidth: .infinity)
        }
        .buttonStyle(CoffeeButtonStyle(primary: true))

        Text("Coffee Asset Pack by [mimi](https://akiesque.itch.io)")
            .font(.caption)
    }

    @ViewBuilder
    private var statusView: some View {
        switch session.status {
        case .inactive:
            Text("Inactive")
        case .running(let start):
            TimelineView(.periodic(from: .now, by: 1)) { _ in
                let elapsed = start.duration(to: .now)
                let time = elapsed.formatted(
                    .time(
                        pattern: .hourMinuteSecond(
                            padHourToLength: 2, roundFractionalSeconds: .down
                        )
                    )
                )
                Text("Running · \(time)")
                    .monospacedDigit()
            }
        case .stopping:
            Text("Stopping…")
        case .failed(let message):
            Label(message, systemImage: "exclamationmark.triangle.fill")
                .font(.callout.weight(.medium))
                .fixedSize(horizontal: false, vertical: true)
        }
    }

    private func selection(for assertion: SleepAssertion) -> Binding<Bool> {
        Binding(
            get: { options.assertions.contains(assertion) },
            set: { selected in
                if selected {
                    options.assertions.insert(assertion)
                } else {
                    options.assertions.remove(assertion)
                }

                options.saveSettings()
            }
        )
    }
}

extension SleepAssertion {
    fileprivate var title: String {
        switch self {
        case .display: "Keep screen on"
        case .idleSystem: "Keep Mac awake"
        case .idleDisk: "Keep disks active"
        case .systemOnAC: "Prevent system sleep on AC power"
        }
    }

    fileprivate var detail: String {
        switch self {
        case .display: "Prevent the display from turning off when idle."
        case .idleSystem: "Prevent sleep when you’re not using your Mac."
        case .idleDisk: "Keep idle hard drives from spinning down."
        case .systemOnAC: "Prevent system sleep only while plugged in."
        }
    }
}
