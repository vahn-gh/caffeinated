---
slice: 05
title: GitHub release
status: draft
spec: ../spec.md
---

# Slice 05: GitHub release

## Goal

Let users preview Caffeinated in the [README](../../../../README.md) and install it from GitHub Releases without Xcode or a local copy of the artwork.

## Steps

- [ ] Confirm the release bundle ID, development team, and version. Add the app icon and configure Developer ID signing and the hardened runtime for release builds.
- [ ] Capture the running popover with elapsed time and Settings with the drink picker. Save cropped screenshots in `docs/screenshots/` and embed both in the README with descriptive alt text.
- [ ] Package the signed app in a versioned `.dmg`. Document installation and the release process. Build, lint, and set `status: in-review`.
- [ ] Complete code review.
- [ ] Run unit tests, check README rendering, sign and notarize the disk image, and staple the ticket. Verify Gatekeeper, installation, and sessions on another Mac.
- [ ] With developer approval, publish the verified disk image on GitHub Releases, link it from the README, and set `status: implemented`.

## Decisions

- **Screenshots:** Show only the app UI. Keep raw artwork out of Git.
- **Signing:** Preserve [local development signing](../../../../Caffeinated.xcconfig) and keep credentials outside the repository. Defer App Sandbox and App Store submission to Slice 06.
