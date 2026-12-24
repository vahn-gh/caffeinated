# Caffeinated

Caffeinated is a macOS menu bar app in development that wraps `caffeinate` to keep your Mac awake without opening Terminal.

Click **Caffeinate** in the menu bar popover to start a session, then **Stop** to end it. **Settings** saves your choices for future sessions without changing a running session.

| Option | Prevents | Default |
| --- | --- | --- |
| `-d` | Display sleep | On |
| `-i` | System sleep due to inactivity | On |
| `-m` | Disk sleep due to inactivity | Off |
| `-s` | System sleep while on AC power | On |

Set an optional duration (`-t`) or leave the session running until you stop it. The planned look uses a light-brown background, brown accents, white text, a pixel font, and separate pixel icons for the menu bar and status indicator.

## Development

Requires Xcode 16 or later. Open `Caffeinated.xcodeproj` and run the `Caffeinated` scheme on My Mac, or build and launch from the repository root:

```sh
xcodebuild -project Caffeinated.xcodeproj -scheme Caffeinated -destination 'platform=macOS' -derivedDataPath .tmp/DerivedData build
open .tmp/DerivedData/Build/Products/Debug/Caffeinated.app
```

The app targets macOS 13 or later. Lint with Xcode's bundled `swift-format`:

```sh
xcrun swift-format lint --strict --recursive Caffeinated CaffeinatedTests
```

Run the unit tests on macOS 14 or later:

```sh
xcodebuild -project Caffeinated.xcodeproj -scheme Caffeinated -destination 'platform=macOS' -derivedDataPath .tmp/DerivedData test
```

See the [app spec](docs/features/init-app/spec.md) for the development plan.
