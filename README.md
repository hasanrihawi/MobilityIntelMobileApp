# Mobility Intel Mobile App

The iOS and Android client for the Mobility Intel platform, written with **Flutter (Dart)**. It talks to the [Mobility Intel Engine](https://github.com/hasanrihawi/MobilityIntelEngine) REST API.

> Imported from Azure DevOps with its **full commit history** (326 commits). Default branch: `chatImplementation`. Branches: `main`, `contactUs`, `iosVersion`, `iosVersion28-05`.

## Features

- Social feed of posts with mentions, comments, reactions, photos and video playback
- Brands, categories, products and editions with charts of daily price and trend data
- Watch lists, notifications and profile management
- In-app chat (Firebase Cloud Firestore) with media attachments
- Authentication and push notifications (Firebase Auth / Messaging), report post / user flows

## Tech stack

- Flutter / Dart (SDK `>=2.7 <3.0`), BLoC (`flutter_bloc`), `get_it` for dependency injection, `fluro` routing
- `dio` / `http` for API calls, `flutter_appauth` for OAuth
- Firebase: core, auth, Firestore, storage, messaging
- `fl_chart`, `flutter_sparkline`, `cached_network_image`, `video_player` / `chewie`, `image_picker`

## Project layout

```
lib/
  config/      routes and themes
  constants/   API paths, colours, auth constants
  models/      data models (posts, brands, categories, chat, ...)
  ui/          screens and widgets
  utils/       helpers
android/  ios/  assets/  test/
```

## Run

```bash
flutter pub get
flutter run
```

Firebase configuration files (`google-services.json`, `GoogleService-Info.plist`) and the API base URL in `lib/constants/api_path.dart` must be set for your own environment. Secrets that were committed originally have been redacted.
