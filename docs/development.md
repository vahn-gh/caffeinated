# Development

Requires Xcode 16 or later and a local copy of the **Coffee Asset Pack by [mimi](https://akiesque.itch.io)**. Before building or running tests, extract these files under `assets/DrinksAssetPack-1/`:

- `Bonus/HotCupTemplate.png`
- `americano.png`
- `cappuccino.png`
- `chocolate.png`
- `espresso.png`
- `latte.png`
- `mocha.png`

The asset catalog links to the local PNGs. Keep the sprites and any modifications out of Git per the [artwork license](../assets/DrinksAssetPack-1/LICENSE.txt). [Pixelify Sans](https://github.com/google/fonts/tree/0bedc6c6c759146230b4ccf176ae6e2054dd5ea2/ofl/pixelifysans) is bundled under the [SIL Open Font License](../assets/PixelifySans/OFL.txt).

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

## Regenerate README screenshots

From the repository root, opt in to the Swift Testing screenshot export:

```sh
TEST_RUNNER_CAFFEINATED_SCREENSHOT_DIR="$PWD/assets/screenshots" \
  xcodebuild -project Caffeinated.xcodeproj -scheme Caffeinated \
  -destination 'platform=macOS' -derivedDataPath .tmp/DerivedData \
  -only-testing:CaffeinatedTests/PopoverScreenshotTests test
```

This overwrites `running.png` and `settings.png` with 2× renders of the popover content. It does not open the popover, start a keep-awake session, or change preferences. Normal test runs skip the export.

See the [app spec](features/init-app/spec.md) for the development plan.
