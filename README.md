# Uranium Mobile App (Flutter)

This folder contains a Flutter mobile app shell that runs the existing website locally from bundled assets.

## What it does

- Preserves all website pages and features by bundling the React app from `src/` into Flutter assets.
- Provides mobile-first navigation:
  - Bottom tabs for primary sections.
  - Drawer menu for all sections and utility pages.
  - Route chips for quick jumps.
- Works for Android and iOS from one codebase.
- Does not require an internet connection to render the site pages.

## Sync website into mobile app

Before running Flutter, build and sync the web app bundle:

- From repository root:
   - `npm run build:mobile-web`

This command:

- Builds the React app (`dist/`)
- Copies the bundle into `mobile_app/assets/web/`

## Install Flutter and run

1. Install Flutter SDK and verify toolchain:
   - `flutter doctor`
2. Generate platform folders (first time only):
   - `flutter create .`
3. Install Node deps (repository root):
   - `npm install`
4. Sync local web bundle into mobile assets (repository root):
   - `npm run build:mobile-web`
5. Install Flutter deps:
   - `flutter pub get`
6. Run Android:
   - `flutter run -d emulator-5554`
7. Run iOS (macOS with Xcode):
   - `flutter run -d ios`

## Notes

- iOS builds require macOS + Xcode.
- Android builds can be done on Windows with Android Studio SDK.
