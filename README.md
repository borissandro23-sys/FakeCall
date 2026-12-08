# FakeCall15

A rootless Theos tweak scaffold for iOS 15+ (arm64).

## Current functionality

- Injects into SpringBoard.
- Displays a full-screen **demo-only** incoming-call screen when triggered.
- The demo screen has Answer and Decline controls. Answer changes the demo state; ending or declining closes the screen.
- It does not place, answer, or interfere with real phone calls.

## Trigger

From a terminal on the jailbroken device, send the Darwin notification:

```sh
notifyutil -p com.borissandro.fakecall15/show
```

If `notifyutil` is unavailable, install the package that provides it or trigger the same Darwin notification from another local tool.

## Build

Pushes to `main` run the GitHub Actions workflow. Download the `FakeCall15-rootless` artifact from the successful run.

## Target

- iOS 15.0+
- arm64
- Rootless jailbreak (Dopamine)
