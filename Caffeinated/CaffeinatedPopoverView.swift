import AppKit
import SwiftUI

struct CaffeinatedPopoverView: View {
    let status: AwakeSession.Status
    @Binding var options: AwakeSessionOptions
    @Binding var selectedDrink: Drink
    let startSession: ([String]) -> Void
    let stopSession: () -> Void
    var now: () -> ContinuousClock.Instant = { .now }
    @State var showsSettings = false
    @FocusState private var durationIsFocused: Bool
    @Environment(\.locale) private var locale

    private var isActive: Bool {
        switch status {
        case .running, .stopping: true
        case .inactive, .failed: false
        }
    }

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
            Image(isActive ? selectedDrink.image : .emptyCup)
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
        .disabled(isActive)

        let arguments = options.arguments
        Button {
            if isActive {
                stopSession()
            } else if let arguments {
                startSession(arguments)
            }
        } label: {
            Text(isActive ? "Stop" : "Caffeinate")
                .frame(maxWidth: .infinity)
        }
        .buttonStyle(CoffeeButtonStyle(primary: true))
        .disabled(isActive ? status == .stopping : arguments == nil)

        HStack(spacing: 12) {
            Button("Settings") { showsSettings = true }
            Spacer()
            Button("Quit") { NSApplication.shared.terminate(nil) }
        }
    }

    private var drinkPicker: some View {
        VStack(spacing: 6) {
            HStack {
                Text("Drink").font(.body.weight(.semibold))
                Spacer()
                Text(selectedDrink.rawValue)
            }

            HStack(spacing: 4) {
                ForEach(Drink.allCases, id: \.self) { drink in
                    Button {
                        selectedDrink = drink
                    } label: {
                        Image(drink.image)
                            .resizable()
                            .interpolation(.none)
                            .frame(width: 32, height: 32)
                            .padding(4)
                            .background(drink == selectedDrink ? Color.champagne : .clear)
                            .border(drink == selectedDrink ? Color.peru : .clear, width: 2)
                            .contentShape(Rectangle())
                    }
                    .buttonStyle(.plain)
                    .help(drink.rawValue)
                    .accessibilityLabel(drink.rawValue)
                    .accessibilityAddTraits(drink == selectedDrink ? .isSelected : [])
                }
            }
        }
        .padding(8)
        .background(Color.raffia)
    }

    @ViewBuilder
    private var settingsPane: some View {
        drinkPicker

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
        switch status {
        case .inactive:
            Text("Inactive")
        case .running(let start):
            TimelineView(.periodic(from: .now, by: 1)) { _ in
                let elapsed = start.duration(to: now())
                let time = elapsed.formatted(
                    .time(
                        pattern: .hourMinuteSecond(
                            padHourToLength: 2, roundFractionalSeconds: .down
                        )
                    ).locale(locale)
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

enum Drink: String, CaseIterable {
    case americano = "Americano"
    case cappuccino = "Cappuccino"
    case espresso = "Espresso"
    case hotChocolate = "Hot Chocolate"
    case latte = "Latte"
    case mocha = "Mocha"

    var image: ImageResource {
        switch self {
        case .americano: .americano
        case .cappuccino: .cappuccino
        case .espresso: .espresso
        case .hotChocolate: .hotChocolate
        case .latte: .latte
        case .mocha: .mocha
        }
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
