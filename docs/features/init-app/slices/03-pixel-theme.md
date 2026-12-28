---
slice: 03
title: Pixel theme and coffee icons
status: implemented
spec: ../spec.md
---

# Slice 03: Pixel theme and coffee icons

## Goal

Give the session popover and Settings a consistent pixel-art look. Show whether a session is running and how long it has been active.

## Steps

- [x] Bundle a redistributable pixel font with its license. Document local artwork setup and credit mimi in the [README](../../../../README.md).
- [x] Credit the original artist in the Settings footer with “Coffee Asset Pack by [mimi](https://akiesque.itch.io)”.
- [x] Keep the original `cup.and.saucer` SF Symbol in the [menu bar](../../../../Caffeinated/CaffeinatedApp.swift).
- [x] Style both [popover panes](../../../../Caffeinated/CaffeinatedPopoverView.swift) with the [spec’s coffee palette](../spec.md#coffee-palette). Use Coffee text on Champagne or Raffia, and Champagne text on Peru controls. Keep disabled controls, focus, and errors distinguishable.
- [x] Pair the session status with a crisp, full-color cup. Keep text labels for inactive, running, stopping, and error states.
- [x] Show elapsed time beside Running (e.g. `Running · 00:12:34`) for both timed and unlimited sessions. Count from successful launch, hide the timer when the session ends, and reset it for each new session.
- [x] Build, lint, and set `status: in-review`.
- [x] Complete code review.
- [x] Verify elapsed time continues across closing the popover and opening Settings, and resets after Stop or timeout. Checked in the running app with unlimited and one-minute sessions.
- [x] Run unit tests and check both appearances, icon clarity, text contrast, and layout. All 7 tests passed; checked light and dark SwiftUI previews of both cup states, the duration field, and Settings.
- [x] Set `status: implemented`.

## Decisions

- **Colors:** Define the five palette colors in [Coffee.xcassets](../../../../assets/Coffee.xcassets) and use Xcode’s generated SwiftUI color symbols.
- **Font:** [Pixelify Sans](https://fonts.google.com/specimen/Pixelify+Sans) for headings and buttons; use the system font for small descriptions and input.
- **Status:** Use the empty cup from `Bonus/HotCupTemplate.png` when inactive and `cappuccino.png` when running. Preserve hard pixel edges when scaling.
- **Artwork:** Use the local `assets/DrinksAssetPack-1/` files at build time. Keep raw and modified sprites out of Git per the [license](../../../../assets/DrinksAssetPack-1/LICENSE.txt).
