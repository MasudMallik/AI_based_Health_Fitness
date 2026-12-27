# AI-Based Health & Fitness

This repository contains a Flutter application for fitness, workouts, and food
tracking. The Flutter client is in [`FRONTEND/fitness_app`](FRONTEND/fitness_app).

## App areas

- Dashboard, profile, and account screens.
- Workout browsing, planning, and session screens.
- A Bengali food-scanner flow for choosing a gallery image and previewing it,
  or entering a food name, quantity, and unit manually.

The scanner is still a UI flow: camera capture, food recognition, nutrition
calculation, and food persistence are not connected yet.

## Run the Flutter app

From the repository root:

```sh
cd FRONTEND/fitness_app
flutter pub get
flutter run
```

See the [Flutter app README](FRONTEND/fitness_app/README.md) for setup details
and the current scanner behavior.
