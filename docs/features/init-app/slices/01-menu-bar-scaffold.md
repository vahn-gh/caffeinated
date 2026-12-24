---
slice: 01
title: Menu bar scaffold
status: implemented
spec: ../spec.md
---

# Slice 01: Menu bar scaffold

## Goal

Create a runnable macOS app that lives in the menu bar, with a popover showing an inactive status and a Quit button.

## Steps

- [x] Create a native SwiftUI macOS app target and shared scheme in Xcode. Configure it to run without a Dock icon or main window.
- [x] Add a `MenuBarExtra` with a placeholder coffee icon, an inactive status, and a Quit button.
- [x] Configure a Swift linter and document how to run it in the README.
- [x] Build the app with Xcode, run the linter, and set `status: in-review`.
- [x] Complete code review.
- [x] Verify menu bar launch, popover interaction, and Quit (confirmed manually by the developer).
- [x] Set `status: implemented`.

## Decisions

- **Deployment target:** macOS 13 or later, the first version with SwiftUI `MenuBarExtra`.
- **Scope:** No `caffeinate` invocation, session controls, or custom pixel assets in this slice.
