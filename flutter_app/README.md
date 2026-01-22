# Rapid Response Team - Flutter App

A beautiful, minimal onboarding screen for the Rapid Response Team emergency alert application.

## Screenshots

The UI matches the provided design with:
- Paw print logo in a bordered square
- Bold "Rapid" title in black
- "Response Team" subtitle in gray
- Location access description
- Black "GET STARTED" button with arrow
- Footer with security badges

## Project Structure

```
lib/
├── main.dart                 # App entry point (uses google_fonts)
├── main_standalone.dart      # Standalone version (no external deps)
├── screens/
│   └── welcome_screen.dart   # Main welcome/onboarding screen
├── widgets/
│   ├── custom_button.dart    # Reusable button component
│   └── logo_widget.dart      # Logo component
└── theme/
    └── app_theme.dart        # App colors and text styles
```

## Quick Start

### Option 1: With Google Fonts (Recommended)

1. Make sure you have Flutter installed
2. Run `flutter pub get`
3. Run `flutter run`

### Option 2: Standalone (No External Dependencies)

Copy the contents of `lib/main_standalone.dart` to your `main.dart` and update `pubspec.yaml`:

```yaml
dependencies:
  flutter:
    sdk: flutter
```

## Dependencies

- `google_fonts: ^6.1.0` - For Inter font family (optional)
- `cupertino_icons: ^1.0.6` - iOS style icons

## Customization

### Colors

Edit `lib/theme/app_theme.dart`:

```dart
static const Color primaryBlack = Color(0xFF000000);
static const Color primaryGray = Color(0xFF6B7280);
static const Color textDark = Color(0xFF374151);
static const Color textLight = Color(0xFF9CA3AF);
```

### Fonts

The app uses Inter font via Google Fonts. To use a different font:

```dart
// In app_theme.dart
static TextStyle get headingPrimary => GoogleFonts.poppins(
  // ... your styles
);
```

## Adding Location Permission

To actually request location permissions, add these packages:

```yaml
dependencies:
  geolocator: ^10.1.0
  permission_handler: ^11.1.0
```

Then in `_handleGetStarted`:

```dart
import 'package:geolocator/geolocator.dart';

Future<void> _requestLocationPermission() async {
  LocationPermission permission = await Geolocator.checkPermission();
  if (permission == LocationPermission.denied) {
    permission = await Geolocator.requestPermission();
  }
}
```

## License

MIT License
