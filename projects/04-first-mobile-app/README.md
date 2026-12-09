# First Mobile App (Dart & Flutter)

> One-line description: A simple, beginner-friendly **Daily Water Tracker** built with Dart and Flutter Material 3.

## What this app does
- Tracks how many glasses of water (250 ml each) you drink today toward a daily goal.
- Displays an animated circular progress ring (`0 / 8`, `0 / 2000 ml`).
- Lets you add (`+ 1 Glass`), undo (`- 1`), change your daily goal (`6`, `8`, `10`, `12` glasses), and view a timestamped log for today.
- Includes a **Reset day** button with a confirmation dialog.
- Uses **zero external packages**—only standard Flutter Material 3 widgets.

## How to install & check it

> **Note:** Flutter is not currently installed on `PATH` on this machine, so the platform runner folders (`android/`, `ios/`, `windows/`, `web/`) still need to be generated once you install Flutter.

1. **Install Flutter SDK** (if you haven't already):
   - Follow the official Windows guide: https://docs.flutter.dev/get-started/install/windows
   - Verify in a new terminal:
     ```powershell
     flutter doctor
     ```
2. **Generate platform folders** inside this project folder (this keeps `lib/main.dart`, `pubspec.yaml`, and `test/widget_test.dart` intact):
   ```powershell
   cd projects\04-first-mobile-app
   flutter create .
   ```
3. **Run the app** (easiest ways to check without needing an Android emulator first):
   - **In Chrome / Edge:**
     ```powershell
     flutter run -d chrome
     ```
   - **As a Windows desktop app:**
     ```powershell
     flutter run -d windows
     ```
   - **On a connected Android phone (USB debugging enabled):**
     ```powershell
     flutter run
     ```
4. **Run the automated widget tests:**
   ```powershell
   flutter test
   ```

## Files in this project
- `pubspec.yaml` — Flutter project configuration
- `lib/main.dart` — Full app UI and state logic
- `test/widget_test.dart` — Automated widget tests
- `analysis_options.yaml` — Dart linter rules
