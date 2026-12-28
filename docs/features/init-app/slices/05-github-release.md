---
slice: 05
title: GitHub release
status: in-review
spec: ../spec.md
---

# Slice 05: GitHub release

## Goal

Let users preview Caffeinated in the [README](../../../../README.md) and install it from GitHub Releases without Xcode or local artwork.

## Steps

- [x] Configure automatic signing, Hardened Runtime, and the macOS app icon for version 0.1.0 (build 1).
- [x] Add installation instructions and [offscreen screenshots](../../../development.md#regenerate-readme-screenshots) of the running timer and Settings drink picker to the README.
- [x] [Build and lint](../../../development.md), then set `status: in-review`.
- [ ] Complete code review.
- [ ] Run unit tests.
- [ ] Choose **Product → Archive** in Xcode. Use the new archive because the trial build lacked the Mac icon.
- [ ] In Organizer, select **Distribute App → Direct Distribution**. Once Apple accepts the submission, export the notarized `Caffeinated.app`.
- [ ] In Finder, compress the exported app as `Caffeinated-0.1.0.zip`. Attach it to a draft GitHub release for `v0.1.0` at the reviewed commit.
- [ ] On another Mac, download and unzip it, move the app to Applications, and open it without bypassing Gatekeeper. Check the icon, artwork, settings, timed and manual sessions, and quit behavior.
- [ ] Publish the verified release, link the ZIP from the README, and check the download link.
- [ ] Set `status: implemented`.

## Decisions

- **ZIP:** Xcode signs and notarizes the app, so there’s no separate disk image to sign or notarize.
- **Manual release:** The developer handles signing, uploads, and publication. Agents must not access accounts or Keychain, change signing settings, or run release commands.
