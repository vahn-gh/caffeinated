# Initialize Caffeinated

Status: draft

## Goal

Build the [README’s macOS menu bar app](../../../README.md) so users can keep their Mac awake without opening Terminal.

## Behavior

- Click the menu bar icon to open a popover with a coffee status indicator and controls to start or stop one session at a time. Show when the session is inactive, running, or failed to start.
- Offer plain-language controls for four assertions: prevent display sleep (`-d`), idle system sleep (`-i`), idle disk sleep (`-m`), and system sleep on AC power (`-s`). Default to idle system sleep and require at least one selection to start.
- Let users set an optional duration. Require a positive duration when set; otherwise keep the session running until stopped. Return to inactive when the session ends, and stop the app’s session on normal quit.
- Use a light-brown pixel theme with a brown accent, white text with readable contrast, and a pixel font. Use artwork from the local `assets/DrinksAssetPack-1/` pack for the separate menu bar and coffee status icons.

## Design

- Proposed stack: a native SwiftUI menu bar app in an Xcode project. The repository currently has no app code or build tooling.
- Run macOS’s `/usr/bin/caffeinate` directly, without a shell, passing the selected flags from `-dims` and `-t` with a timeout in seconds when set. Confirm the minimum macOS version before scaffolding.

## New dependencies

### Runtime dependencies

None beyond macOS and its bundled `caffeinate`. The pixel font must be redistributable.

### Dev dependencies

Xcode and the macOS SDK.

## Slices

1. [Scaffold a runnable menu bar app with a basic status popover and quit control.](slices/01-menu-bar-scaffold.md)
2. Implement session controls, assertion selection, optional duration, and process lifecycle.
3. Apply the pixel theme and font, and adapt the supplied coffee artwork for both icons.

## Asset credits

Coffee Asset Pack by [mimi](https://akiesque.itch.io). The included `LICENSE.txt` permits use and adaptation in software but prohibits sharing raw assets, modified or unmodified. Keep the pack and raw derivatives out of version control.

## Out of scope

Other `caffeinate` flags, launching arbitrary commands, launch at login, and distribution packaging.
