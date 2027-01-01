# Pomodoro Timer

A Flutter app for working in focused sessions with regular breaks. It keeps track of your sessions and remembers your settings between launches.

## Features

- **Focus, short break and long break timers**, set to 25, 5 and 15 minutes by default.
- **Long break after every four focus sessions**, which can be turned off.
- **Adjustable durations** from the settings screen.
- **Optional auto-start** for breaks and focus sessions.
- **Daily and all-time statistics** for completed sessions and focus minutes.
- **Local storage only.** Settings and statistics stay on the device.

## Built with

- Flutter (Dart SDK 3.7.2 or later)
- `provider` for state management
- `shared_preferences` for local storage

## Getting started

Install [Flutter](https://docs.flutter.dev/get-started/install), then run:

```sh
git clone https://github.com/theiyappan/pomodoro_app.git
cd pomodoro_app
flutter pub get
flutter run
```

To build an Android release:

```sh
flutter build apk --release
```

## Project structure

```text
lib/
├── main.dart       App setup and theme handling
├── models/         Session statistics
├── providers/      Timer state and logic
├── screens/        Home and settings screens
├── services/       Saved preferences
├── utils/          Themes and constants
└── widgets/        Circular timer, controls, statistics card, theme switch
```

## Roadmap

- Add the light and dark theme switch to the home screen. Both themes are built, but the switch is not shown yet.
- Play a sound and vibrate when a timer ends. The settings exist, but the alerts are not implemented yet.
- Show a notification when the app is in the background.
- Replace the default widget test with tests for the timer.
