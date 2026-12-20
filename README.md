# HAIDER WATCH ULTIMATE

A SwiftUI watchOS starter app for Apple Watch Series 3 and newer, targeting watchOS 8.0+.

## Build

Every push to `main`, or a manual run from the Actions tab, starts a macOS GitHub Actions build.

The workflow installs Tuist, generates the Xcode project, and compiles the watchOS app.

## Important signing and installation notes

The workflow currently produces an **unsigned .app build artifact**, not an installable IPA. It is intended to verify that the source compiles.

Installing on a physical Apple Watch requires a valid watchOS signing identity and provisioning profile compatible with the watch and the distribution method. Ad Hoc distribution requires the watch UDID to be registered in the developer account. An iPhone P12/mobileprovision pair alone does not prove watchOS eligibility.

Do not commit certificate files, provisioning profiles, passwords, or private keys. Store signing secrets only in GitHub Actions Secrets after verifying the certificate and profile type.

## Project structure

- `Project.swift`: Tuist project definition
- `Sources/`: SwiftUI watch app
- `.github/workflows/build-watch.yml`: automated macOS build
