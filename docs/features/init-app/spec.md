# Initialize Caffeinated

Status: draft

## Goal

Build the [README’s macOS menu bar app](../../../README.md) so users can keep their Mac awake without opening Terminal.

## Behavior

- Click the menu bar icon to see the coffee status indicator and one primary button: **Caffeinate** when inactive, **Stop** while running. Show launch errors in the popover. Only clicking Caffeinate starts a session.
- By default, prevent display sleep (`-d`), idle system sleep (`-i`), and system sleep on AC power (`-s`). Keep disk sleep prevention (`-m`) off unless selected. Let users customize these options in Settings. Remember their choices across launches and apply them to the next session.
- Default to no timeout. Let users opt in and set a positive duration; otherwise keep the session running until stopped. Return to inactive when the session ends, and stop the app’s session on normal quit.
- Use a light-brown pixel theme with a brown accent, white text with readable contrast, and a pixel font. Use artwork from the local `assets/DrinksAssetPack-1/` pack for the separate menu bar and coffee status icons.

## Design

- Use a native SwiftUI menu bar app in an Xcode project, targeting macOS 13 or later.
- Run macOS’s `/usr/bin/caffeinate` directly, without a shell, passing the selected flags from `-dims` and `-t` with a timeout in seconds when set.

## New dependencies

### Runtime dependencies

None beyond macOS and its bundled `caffeinate`. The pixel font must be redistributable.

### Dev dependencies

Xcode 16 or later, including the macOS SDK and `swift-format` for linting.

## Slices

1. [Scaffold a runnable menu bar app with a basic status popover and quit control.](slices/01-menu-bar-scaffold.md)
2. [Implement session controls, assertion selection, optional duration, and process lifecycle.](slices/02-awake-sessions.md)
3. Apply the pixel theme and font, and adapt the supplied coffee artwork for both icons.

## Asset credits

Coffee Asset Pack by [mimi](https://akiesque.itch.io). The included `LICENSE.txt` permits use and adaptation in software but prohibits sharing raw assets, modified or unmodified. Keep the pack and raw derivatives out of version control.

## Out of scope

Other `caffeinate` flags, launching arbitrary commands, launch at login, and distribution packaging.
