import SwiftUI

extension Font {
    static func pixel(_ size: CGFloat) -> Font {
        .custom("PixelifySans-Regular", fixedSize: size).weight(.semibold)
    }
}

struct CoffeeButtonStyle: ButtonStyle {
    @Environment(\.isEnabled) private var isEnabled
    var primary = false

    func makeBody(configuration: Configuration) -> some View {
        let highlighted = primary && isEnabled
        let shadowHeight: CGFloat = configuration.isPressed ? 0 : 3

        return configuration.label
            .font(.pixel(primary ? 19 : 15))
            .foregroundStyle(highlighted ? Color.champagne : .coffee)
            .padding(.horizontal, 12)
            .padding(.vertical, primary ? 8 : 5)
            .background(highlighted ? Color.peru : .raffia)
            .border(isEnabled ? Color.coffee : .barleyCorn, width: 2)
            .background(Color.barleyCorn.offset(y: shadowHeight))
            .offset(y: 3 - shadowHeight)
            .padding(.bottom, 3)
    }
}

struct CoffeeToggleStyle: ToggleStyle {
    @Environment(\.isEnabled) private var isEnabled

    func makeBody(configuration: Configuration) -> some View {
        Button {
            configuration.isOn.toggle()
        } label: {
            HStack(alignment: .top, spacing: 10) {
                Rectangle()
                    .fill(configuration.isOn ? Color.peru : .champagne)
                    .frame(width: 16, height: 16)
                    .border(Color.coffee, width: 2)
                    .overlay {
                        if configuration.isOn {
                            Image(systemName: "checkmark")
                                .font(.system(size: 10, weight: .black))
                                .foregroundStyle(Color.champagne)
                        }
                    }
                configuration.label
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .opacity(isEnabled ? 1 : 0.7)
        .accessibilityRepresentation {
            Toggle(isOn: configuration.$isOn) { configuration.label }
                .toggleStyle(.checkbox)
        }
    }
}
