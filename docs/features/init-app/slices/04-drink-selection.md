---
slice: 04
title: Drink selection
status: implemented
spec: ../spec.md
---

# Slice 04: Drink selection

## Goal

Let users choose the drink shown in the [popover](../../../../Caffeinated/CaffeinatedPopoverView.swift) during an active session.

## Steps

- [x] Link the remaining drink sprites in [Coffee.xcassets](../../../../assets/Coffee.xcassets) and update the [local artwork setup](../../../development.md). Keep the original PNGs out of Git.
- [x] Add a drink picker in Settings with Americano, Cappuccino, Espresso, Hot Chocolate, Latte, and Mocha. Save the choice across launches.
- [x] Show the chosen drink while running. Keep the inactive cup and menu bar icon unchanged.
- [x] Build, lint, and set `status: in-review`.
- [x] Review the picker and confirm it updates only the saved drink, not session or timer state.
- [x] Run unit tests (7 passed), verify all six drink assets in the compiled catalog, and confirm the selection was saved in macOS preferences. The developer confirmed the app runs and waived visual testing. Relaunch and live switching were not independently exercised.
- [x] Set `status: implemented`.

## Decisions

- **Default:** Cappuccino preserves the existing artwork.
- **Timing:** Apply the visual change immediately, independently of the sleep options that apply to the next session.
