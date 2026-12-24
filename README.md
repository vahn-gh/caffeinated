# Caffeinated

Caffeinated is a macOS menu bar app in development that wraps `caffeinate` to keep your Mac awake without opening Terminal.

The popover will show a coffee status indicator, start and stop controls, and four sleep-prevention options:

| Option | Prevents |
| --- | --- |
| `-d` | Display sleep |
| `-i` | System sleep due to inactivity |
| `-m` | Disk sleep due to inactivity |
| `-s` | System sleep while on AC power |

Set an optional duration (`-t`) or leave the session running until you stop it. The planned look uses a light-brown background, brown accents, white text, a pixel font, and separate pixel icons for the menu bar and status indicator.

## Development

Requires Xcode 16 or later. Open `Caffeinated.xcodeproj` and run the `Caffeinated` scheme on My Mac, or build and launch from the repository root:

```sh
xcodebuild -project Caffeinated.xcodeproj -scheme Caffeinated -destination 'platform=macOS' -derivedDataPath .tmp/DerivedData build
open .tmp/DerivedData/Build/Products/Debug/Caffeinated.app
```

The app targets macOS 13 or later. Lint with Xcode's bundled `swift-format`:

```sh
xcrun swift-format lint --strict --recursive Caffeinated
```

See the [app spec](docs/features/init-app/spec.md) for the development plan.
