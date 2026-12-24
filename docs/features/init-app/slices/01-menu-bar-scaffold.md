---
slice: 01
title: Menu bar scaffold
status: draft
spec: ../spec.md
---

# Slice 01: Menu bar scaffold

## Goal

Create a runnable macOS app that lives in the menu bar, with a popover showing an inactive status and a Quit button.

## Steps

- [ ] Create a native SwiftUI macOS app target and shared scheme in Xcode. Configure it to run without a Dock icon or main window.
- [ ] Add a `MenuBarExtra` with a placeholder coffee icon, an inactive status, and a Quit button.
- [ ] Configure a Swift linter and document how to run it in the README.
- [ ] Build the app with Xcode, run the linter, and set `status: in-review`.
- [ ] Complete code review.
- [ ] Verify menu bar launch, popover interaction, and Quit.
- [ ] Set `status: implemented`.

## Decisions

- **Deployment target:** Propose macOS 13 or later, the first version with SwiftUI `MenuBarExtra`.
- **Scope:** No `caffeinate` invocation, session controls, or custom pixel assets in this slice.
