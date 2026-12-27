# AI Fitness Flutter App

This Flutter client contains the app's account, dashboard, profile, workout,
and food-scanner screens.

## Getting started

Install a Flutter SDK compatible with the Dart constraint in `pubspec.yaml`,
then run these commands from this directory:

```sh
flutter pub get
flutter run
```

Run the analyzer with:

```sh
flutter analyze
```

## Food scanner status

- **Gallery:** Select an image with the platform image picker and preview it.
  Canceling selection returns to the scanner home screen.
- **Camera:** The scanner camera screen is a placeholder; camera capture is
  not connected yet.
- **Manual entry:** Enter a food name, a positive quantity, and a unit
  (grams, pieces, or milliliters). The form validates these fields and can
  pass the values to an optional `onAddFood` callback.

The current scanner does not recognize food, calculate nutrition, or persist
food entries. The manual-entry screen is opened without an add callback, so
submitting it reports that adding food is not connected.

## Learn Flutter

- [Flutter documentation](https://docs.flutter.dev/)
- [Flutter learning resources](https://docs.flutter.dev/reference/learning-resources)
