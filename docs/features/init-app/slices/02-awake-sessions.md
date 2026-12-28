---
slice: 02
title: Awake sessions
status: implemented
spec: ../spec.md
---

# Slice 02: Awake sessions

## Goal

Start a session with one **Caffeinate** button in the [popover](../../../../Caffeinated/CaffeinatedPopoverView.swift). Enable display and system sleep prevention by default, with disk sleep prevention available in Settings.

## Steps

- [x] Launch `/usr/bin/caffeinate` directly, prevent overlapping sessions, handle process exit, and stop the app’s child on normal quit.
- [x] Replace Start with Caffeinate. Change the same button to Stop while running. Keep status, optional duration, Settings, and Quit in the main popover.
- [x] Move the four toggles to a Settings pane inside the popover. Explain each option in plain language, including the AC power restriction on `-s`. Require at least one selection.
- [x] Default to `-d`, `-i`, and `-s` with `-m` off. Save choices across launches and update the [unit tests](../../../../CaffeinatedTests/AwakeSessionOptionsTests.swift) for defaults and custom selections.
- [x] Build, run the linter, and set `status: in-review`.
- [x] Complete code review.
- [x] Run unit tests and verify default and customized sessions, saved preferences, Stop, timeout, and Quit. All 7 unit tests passed. Live checks confirmed the expected power assertions, settings persistence, automatic return to Inactive after a one-minute session, and child cleanup on Stop and Quit.
- [x] Set `status: implemented`.

## Decisions

- **Settings:** Changes apply to the next session. Editing settings never starts or restarts a session.
- **Duration:** No timeout by default. When enabled, require a positive whole number of minutes before starting.
- **Scope:** Keep the placeholder icon and styling from Slice 01.
