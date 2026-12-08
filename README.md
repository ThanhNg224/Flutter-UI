# Flutter UI Gallery

**A Flutter gallery for exploring complete screen layouts.** Browse dashboard and app examples to study how navigation, themes, and reusable widgets fit together.

## Explore the gallery

- **Screen patterns:** dashboards for analytics, banking, health, smart home, and utility tracking, alongside larger sample apps.
- **Shared UI:** a launcher and screen catalogue, a dark-mode toggle, and a MobX store for theme and language state.
- **Integration examples:** Firebase authentication and messaging, local notifications, and a OneSignal integration. These are examples, not a bundled service.

| Start here | What to look for |
| --- | --- |
| [App entry point](lib/main.dart) | Flutter bootstrap, integrations, and app-wide state |
| [Screen catalogue](lib/main/screens/ProKitScreenListing.dart) | How themed examples are listed and displayed |
| [App store](lib/main/store/AppStore.dart) | Theme and language changes shared across screens |
| [Notification adapter](lib/api/firebase_api.dart) | Firebase messaging and local-notification wiring |

## Run locally

Use a Flutter SDK that includes **Dart 3.7 or newer**, as required by [the checked-in lockfile](pubspec.lock). Set up an Android emulator or device, then run:

```sh
flutter pub get
flutter devices
flutter run
```

Startup initializes Firebase, not just the demos that mention it. Use your own development Firebase configuration for the target platform, and configure OneSignal before testing its notification flow. [Platform selection](lib/firebase_options.dart) does not configure every Flutter target.

`flutter analyze` is available for source checks. The repository's [counter test](test/widget_test.dart) is still a scaffold and does not verify the gallery. An Android build, connected services, and device behavior were not verified in the last maintenance pass.
