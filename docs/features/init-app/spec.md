# Initialize Caffeinated

Status: draft

## Goal

Build the [README’s macOS menu bar app](../../../README.md) so users can keep their Mac awake without opening Terminal.

## Behavior

- Click the menu bar icon to see the coffee status indicator and one primary button: **Caffeinate** when inactive, **Stop** while running. Show elapsed time while running and display launch errors in the popover. Only clicking Caffeinate starts a session.
- By default, prevent display sleep (`-d`), idle system sleep (`-i`), and system sleep on AC power (`-s`). Keep disk sleep prevention (`-m`) off unless selected. Let users customize these options in Settings. Remember their choices across launches and apply them to the next session.
- Default to no timeout. Let users opt in and set a positive duration; otherwise keep the session running until stopped. Return to inactive when the session ends, and stop the app’s session on normal quit.
- Use the [coffee palette](#coffee-palette) and a pixel font across the popover and Settings. Keep the `cup.and.saucer` SF Symbol in the menu bar. Use artwork from the local `assets/DrinksAssetPack-1/` pack for session status in the popover.

## Design

- Use a native SwiftUI menu bar app in an Xcode project, targeting macOS 13 or later.
- Run macOS’s `/usr/bin/caffeinate` directly, without a shell, passing the selected flags from `-dims` and `-t` with a timeout in seconds when set.
- Use Xcode Direct Distribution to sign and notarize `Caffeinated.app`, then publish it as a ZIP on GitHub Releases. Users must not need Xcode or a local copy of the artwork.
- For the later Mac App Store release, verify that `/usr/bin/caffeinate` creates the intended power assertions under App Sandbox before preparing the submission.

### Coffee palette

| Color | Hex | Role |
| --- | --- | --- |
| Coffee | `#452815` | Main text and outlines |
| Peru | `#73411F` | Primary button and selected controls |
| Barley Corn | `#B6885D` | Decorative borders and pixel shadows |
| Raffia | `#E0C4A0` | Secondary surfaces |
| Champagne | `#E8D2B8` | Main background and text on dark controls |

## New dependencies

### Runtime dependencies

None beyond macOS and its bundled `caffeinate`. The pixel font must be redistributable.

### Dev dependencies

Xcode 16 or later, including the macOS SDK and `swift-format` for linting.

## Slices

1. [Scaffold a runnable menu bar app with a basic status popover and quit control.](slices/01-menu-bar-scaffold.md)
2. [Implement session controls, assertion selection, optional duration, and process lifecycle.](slices/02-awake-sessions.md)
3. [Apply the pixel theme and font, and use the supplied coffee artwork for session status.](slices/03-pixel-theme.md)
4. [Let users choose the drink icon shown in the popover during an active session.](slices/04-drink-selection.md)
5. [Add README screenshots and publish the notarized app as a ZIP on GitHub Releases.](slices/05-github-release.md)
6. [Verify the sandboxed release and submit to the Mac App Store.](slices/06-app-store-distribution.md)

## Asset credits

Coffee Asset Pack by [mimi](https://akiesque.itch.io). The included `LICENSE.txt` permits use and adaptation in software but prohibits sharing raw assets, modified or unmodified. Keep the pack and raw derivatives out of version control.

## Out of scope

Other `caffeinate` flags, launching arbitrary commands, and launch at login.
