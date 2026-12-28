---
slice: 06
title: Mac App Store distribution
status: draft
spec: ../spec.md
---

# Slice 06: Mac App Store distribution

## Goal

Verify that Caffeinated keeps your Mac awake under App Sandbox, then submit the sandboxed build to Apple for review.

## Steps

### 1. Verify App Sandbox on your Mac

- [ ] Quit any running copy of Caffeinated. In Xcode, select **Caffeinated target → Signing & Capabilities → + Capability → App Sandbox**. Keep automatic signing and leave optional permissions off.
- [ ] Run **Caffeinated → My Mac**. In **Activity Monitor → CPU**, show the **Sandbox** column and confirm **Caffeinated** says **Yes**.
- [ ] Plug into AC power. In Terminal, run `pmset -g assertions` before and after clicking **Caffeinate**. Under **Listed by owning process**, look for new `caffeinate` entries for `PreventUserIdleDisplaySleep`, `PreventUserIdleSystemSleep`, and `PreventSystemSleep` with the default settings.
- [ ] Click **Stop** and rerun `pmset -g assertions`. Confirm those entries disappear. Enable **Settings → Keep disks active**, start a one-minute session, and check for `PreventDiskIdle`. Confirm the session’s entries disappear on timeout and again when you quit during a new session.

**Stop here if the assertions are missing or persist.** Save the error or `pmset` output and review [AwakeSession](../../../../Caffeinated/AwakeSession.swift) before preparing the store listing. A running timer alone doesn’t prove the Mac will stay awake.

### 2. Prepare the submission

- [ ] In Xcode, confirm **General → Identity** shows `com.caffeinated.app` and check the version and build number. In [App Store Connect](https://appstoreconnect.apple.com/apps), choose **Apps → + → New App → macOS**. Select the same bundle ID, an available name, your primary language, and a unique SKU (for example, `caffeinated-mac`).
- [ ] Review the app’s use of `UserDefaults` for local settings. Include a `PrivacyInfo.xcprivacy` manifest in the app target declaring `NSPrivacyAccessedAPICategoryUserDefaults` with reason `CA92.1` for the app’s own preferences. Confirm the [required reason](https://developer.apple.com/documentation/bundleresources/describing-use-of-required-reason-api) matches the submitted build.
- [ ] Complete the macOS listing: matching version, Utilities category, description, keywords, copyright, age rating, pricing, availability, support URL, privacy policy URL, and App Privacy answers. Capture the running popover and Settings on a 1280 × 800 or 1440 × 900 desktop for the Mac screenshots.
- [ ] Add review contact details and notes: “Caffeinated has no Dock icon or main window. Click the coffee cup in the menu bar, then Caffeinate. Click Stop to end the session. No sign-in is required.”
- [ ] [Build and lint](../../../development.md), then set `status: in-review`. Review the project changes and listing, then run the [unit tests](../../../development.md).

### 3. Upload and submit

- [ ] In Xcode, choose **Product → Archive**. In Organizer, select the new archive, **Validate App**, then **Distribute App → App Store Connect → Upload**. Do not upload the GitHub ZIP.
- [ ] After processing, open the macOS version in App Store Connect, select the uploaded build, answer export compliance questions, and choose a release option.
- [ ] Click **Add for Review**, then **Submit for Review**. Confirm the submission appears in **App Review** and set `status: implemented`.

## Decisions

- **Developer-only:** You perform every step. Agents do not change signing, access Apple accounts or Keychain, upload, or submit builds.
- **Distribution:** Keep [GitHub releases](05-github-release.md) on Developer ID / Direct Distribution. This slice ends at submission, not Apple approval or publication.
