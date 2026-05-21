# WYSA Final Functional Responsive Flutter App

## Fixed in this version

- Fixed `TextEditingController was used after being disposed` in Profile edit.
- Added uploaded WYSA logo as asset: `assets/images/wysa_logo.jpg`.
- Kept WYSA-style gradient and color direction from the provided screens.
- Functional login with validation.
- Persisted username using SharedPreferences.
- Home screen uses saved username.
- Profile edit updates username everywhere.
- Mood tracker saves selected mood.
- Mood history shows saved moods and persists them.
- Responsive layouts for small, medium, and large mobile screens.
- Custom bottom navigation to avoid Flutter BottomNavigationBar overflow.
- Removed risky fixed heights that caused RenderFlex overflow.

## Login Validation

- Username required
- Username minimum 3 characters
- Password required
- Password minimum 6 characters

## Run

```bash
flutter pub get
flutter run
```

## Main Files

```text
lib/main.dart
lib/core/state/app_state.dart
lib/screens/auth/login_screen.dart
lib/screens/home/home_screen.dart
lib/screens/mood/mood_tracker_screen.dart
lib/screens/mood/mood_history_screen.dart
lib/screens/profile/profile_screen.dart
```
