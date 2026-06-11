# Block Puzzle Mania

A production-oriented Flutter block puzzle game scaffold using Clean Architecture, BLoC/Cubit state management, Google Mobile Ads, RevenueCat purchases, Firebase Analytics/Crashlytics, and persisted high scores.

## Setup

1. Install Flutter and platform toolchains.
2. Run `flutter pub get`.
3. Configure Firebase:
   - Create a Firebase project.
   - Add Android and iOS apps.
   - Add `android/app/google-services.json` and `ios/Runner/GoogleService-Info.plist`.
4. Configure AdMob:
   - Test IDs are already included in `lib/services/ad_service.dart` and platform manifests.
   - Replace test IDs with production banner, rewarded, interstitial, and app IDs before release.
5. Configure RevenueCat:
   - Create a RevenueCat project.
   - Create the `premium` entitlement.
   - Add `remove_ads`, `extra_life_pack`, and `hint_pack` products.
   - Connect App Store Connect and Google Play Console.
   - Run with `--dart-define=REVENUECAT_GOOGLE_API_KEY=... --dart-define=REVENUECAT_APPLE_API_KEY=...`.

## Commands

```bash
flutter pub get
flutter test
flutter run
flutter build apk --release
flutter build ios --release
```

## Architecture

- `lib/core`: constants, themes, utilities, and dependency injection.
- `lib/features/game`: 8x8 block puzzle domain, Cubit game rules, CustomPaint board, and drag/drop UI.
- `lib/features/shop`: RevenueCat-backed shop state and UI.
- `lib/features/settings`: theme, sound/music, and high-score preferences.
- `lib/services`: AdMob, RevenueCat, and Firebase Analytics wrappers.

## Gameplay Rules

- Place tray blocks onto an 8x8 board.
- Each placed cell awards 10 points.
- Completed rows clear, shift remaining rows down, and award 50 points per row.
- Clearing four or more rows adds a 100-point bonus.
- Game over triggers when no tray block can fit anywhere.
- A single revive clears the bottom two rows and resumes the session.
