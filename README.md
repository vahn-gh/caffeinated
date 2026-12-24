# Caffeinated

Caffeinated is a macOS menu bar app in development that wraps `caffeinate` to keep your Mac awake without opening Terminal.

Click **Caffeinate** in the menu bar popover to start a session, then **Stop** to end it. **Settings** saves your choices for future sessions without changing a running session.

| Option | Prevents | Default |
| --- | --- | --- |
| `-d` | Display sleep | On |
| `-i` | System sleep due to inactivity | On |
| `-m` | Disk sleep due to inactivity | Off |
| `-s` | System sleep while on AC power | On |

Set an optional duration (`-t`) or leave the session running until you stop it. The app uses a [five-color coffee palette](docs/features/init-app/spec.md#coffee-palette), a pixel font, and pixel art for the session status. The menu bar uses the macOS cup and saucer icon.

## Development

Requires Xcode 16 or later and a local copy of the **Coffee Asset Pack by [mimi](https://akiesque.itch.io)**. Before building or running tests, extract these files under `assets/DrinksAssetPack-1/`:

- `Bonus/HotCupTemplate.png`
- `cappuccino.png`

The asset catalog links to the local PNGs. Keep the sprites and any modifications out of Git per the [artwork license](assets/DrinksAssetPack-1/LICENSE.txt). [Pixelify Sans](https://github.com/google/fonts/tree/0bedc6c6c759146230b4ccf176ae6e2054dd5ea2/ofl/pixelifysans) is bundled under the [SIL Open Font License](assets/PixelifySans/OFL.txt).

Open `Caffeinated.xcodeproj` and run the `Caffeinated` scheme on My Mac, or build and launch from the repository root:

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
