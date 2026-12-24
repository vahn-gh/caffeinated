---
slice: 06
title: Mac App Store distribution
status: draft
spec: ../spec.md
---

# Slice 06: Mac App Store distribution

## Goal

Bring Caffeinated to the Mac App Store after the [GitHub release](05-github-release.md).

## Steps

- [ ] Configure App Sandbox and Mac App Store signing for the store build.
- [ ] Check that the sandboxed [session](../../../../Caffeinated/AwakeSession.swift) creates and releases the intended power assertions. If sandboxing blocks this, review alternatives before changing the implementation.
- [ ] Prepare the App Store listing, screenshots, support and privacy details. Build, lint, and set `status: in-review`.
- [ ] Complete code review.
- [ ] Run unit tests, validate the signed archive, and verify installation and sessions on another Mac.
- [ ] With developer approval, submit the build and listing through App Store Connect and set `status: implemented` once verification is complete.

## Decisions

- **Signing:** Keep App Store signing separate from Developer ID signing for GitHub Releases.
