import AppKit
import SwiftUI

struct AwakeSessionView: View {
    @ObservedObject var session: AwakeSession
    @Binding var options: AwakeSessionOptions
    @State private var showsSettings = false

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            if showsSettings {
                settingsPane
            } else {
                sessionPane
            }
        }
        .padding()
        .frame(width: 300, alignment: .leading)
    }

    @ViewBuilder
    private var sessionPane: some View {
        Text("Caffeinated")
            .font(.headline)
        statusView

        VStack(alignment: .leading, spacing: 8) {
            Toggle("Limit duration", isOn: $options.limitsDuration)

            if options.limitsDuration {
                TextField("Minutes", text: $options.durationMinutes)
                Text("Enter a positive whole number of minutes.")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
        }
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
        .buttonStyle(.borderedProminent)
        .disabled(session.isActive ? session.status == .stopping : arguments == nil)

        Divider()
        HStack {
            Button("Settings") { showsSettings = true }
            Spacer()
            Button("Quit") { NSApplication.shared.terminate(nil) }
        }
    }

    @ViewBuilder
    private var settingsPane: some View {
        HStack {
            Text("Settings")
                .font(.headline)
            Spacer()
            Button("Done") { showsSettings = false }
        }

        Text("Choose at least one option for your next session.")
            .font(.caption)
            .foregroundStyle(.secondary)

        ForEach(SleepAssertion.allCases, id: \.self) { assertion in
            Toggle(isOn: selection(for: assertion)) {
                VStack(alignment: .leading, spacing: 2) {
                    Text(assertion.title)
                    Text(assertion.detail)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                        .fixedSize(horizontal: false, vertical: true)
                }
            }
            .disabled(options.assertions == [assertion])
        }
    }

    @ViewBuilder
    private var statusView: some View {
        switch session.status {
        case .inactive:
            Text("Inactive")
                .foregroundStyle(.secondary)
        case .running:
            Text("Running")
        case .stopping:
            Text("Stopping…")
                .foregroundStyle(.secondary)
        case .failed(let message):
            Text(message)
                .foregroundStyle(.red)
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
