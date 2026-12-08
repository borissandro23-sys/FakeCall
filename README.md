# FakeCall15

A rootless Theos tweak scaffold targeting iOS 15 and arm64 devices.

## Current state

- Builds a minimal SpringBoard-injected tweak package.
- Uses the rootless package layout for Dopamine.
- Logs a message when the tweak is loaded.

This is only the project skeleton. It does **not** display or simulate an incoming call yet.

## Build

The GitHub Actions workflow in `.github/workflows/build.yml` builds the Debian package and uploads it as the `FakeCall15-rootless` artifact.

## Target

- iOS 15.0+
- arm64
- Rootless jailbreak
