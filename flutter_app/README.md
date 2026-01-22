# Rapid Response Team - Flutter App

100% pixel-perfect Flutter conversion of the HTML/Tailwind CSS design.

## Design Specifications

### Colors (from Tailwind)
| Token | Value | Usage |
|-------|-------|-------|
| `textBlack` | `#000000` | Primary text, logo border |
| `graySubtitle` | `#9CA3AF` | "Response Team" text, footer |
| `gray200` | `#E5E7EB` | Footer dot separator |
| `gray800` | `#1F2937` | Button active state |
| `bgWhite` | `#FFFFFF` | Background |

### Typography
| Element | Font | Size | Weight | Letter Spacing |
|---------|------|------|--------|----------------|
| Title "Rapid" | Inter | 40px | 800 | -0.5px |
| Subtitle | Inter | 40px | 800 | -0.5px |
| Description | Inter | 19px | 500 | normal |
| Button | Inter | 14px | 700 | 0.2em (2.8px) |
| Footer | JetBrains Mono | 10px | 400 | 0.15em (1.5px) |

### Spacing (Tailwind rem → px)
| Class | Pixels |
|-------|--------|
| `px-8` | 32px |
| `pt-16` | 64px |
| `pb-4` | 16px |
| `pb-8` | 32px |
| `mb-8` | 32px |
| `mb-10` | 40px |
| `space-y-6` | 24px |
| `gap-3` | 12px |
| `w-12/h-12` | 48px |
| `w-16/h-16` | 64px |
| `max-w-md` | 448px |
| `max-w-[320px]` | 320px |

## Project Structure

```
lib/
├── main.dart                 # Entry point (uses google_fonts)
├── main_standalone.dart      # Single-file version (no deps)
├── screens/
│   └── welcome_screen.dart   # Welcome screen widget
├── widgets/
│   ├── custom_button.dart    # Reusable button
│   └── logo_widget.dart      # Logo component
└── theme/
    └── app_theme.dart        # Design tokens & theme
```

## Quick Start

### Option 1: With Google Fonts

```bash
cd flutter_app
flutter pub get
flutter run
```

### Option 2: Standalone (Zero Dependencies)

Copy `lib/main_standalone.dart` contents to your `main.dart`.

Update `pubspec.yaml`:
```yaml
dependencies:
  flutter:
    sdk: flutter
```

**Note:** The standalone version uses system fonts. For exact font matching, 
download Inter and JetBrains Mono fonts and add them to your assets.

## Adding Custom Fonts (Optional)

1. Download fonts:
   - [Inter](https://fonts.google.com/specimen/Inter)
   - [JetBrains Mono](https://fonts.google.com/specimen/JetBrains+Mono)

2. Add to `pubspec.yaml`:
```yaml
flutter:
  fonts:
    - family: Inter
      fonts:
        - asset: assets/fonts/Inter-Regular.ttf
          weight: 400
        - asset: assets/fonts/Inter-Medium.ttf
          weight: 500
        - asset: assets/fonts/Inter-Bold.ttf
          weight: 700
        - asset: assets/fonts/Inter-ExtraBold.ttf
          weight: 800
    - family: JetBrains Mono
      fonts:
        - asset: assets/fonts/JetBrainsMono-Regular.ttf
```

## Location Permission Setup

To add actual location functionality:

### 1. Add dependencies
```yaml
dependencies:
  geolocator: ^10.1.0
  permission_handler: ^11.1.0
```

### 2. Android (`android/app/src/main/AndroidManifest.xml`)
```xml
<uses-permission android:name="android.permission.ACCESS_FINE_LOCATION" />
<uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION" />
```

### 3. iOS (`ios/Runner/Info.plist`)
```xml
<key>NSLocationWhenInUseUsageDescription</key>
<string>Grant location access to see alerts in your district</string>
<key>NSLocationAlwaysUsageDescription</key>
<string>Grant location access to ensure help reaches you quickly</string>
```

### 4. Implementation
```dart
import 'package:geolocator/geolocator.dart';

Future<void> requestLocationPermission() async {
  LocationPermission permission = await Geolocator.checkPermission();
  
  if (permission == LocationPermission.denied) {
    permission = await Geolocator.requestPermission();
  }
  
  if (permission == LocationPermission.deniedForever) {
    // Handle permanently denied
    return;
  }
  
  // Permission granted - get location
  Position position = await Geolocator.getCurrentPosition();
  print('Location: ${position.latitude}, ${position.longitude}');
}
```

## HTML to Flutter Mapping

| HTML/Tailwind | Flutter |
|---------------|---------|
| `<div class="flex flex-col">` | `Column()` |
| `<div class="flex-grow">` | `Expanded()` |
| `mt-auto` | `Spacer()` |
| `w-full` | `width: double.infinity` |
| `h-16` | `height: 64` |
| `border border-black` | `Border.all(color: Colors.black, width: 1)` |
| `bg-white/20` | `Colors.white.withOpacity(0.2)` |
| `text-[40px]` | `fontSize: 40` |
| `font-extrabold` | `fontWeight: FontWeight.w800` |
| `leading-[1.1]` | `height: 1.1` |
| `tracking-tight` | `letterSpacing: -0.5` |
| `tracking-[0.2em]` | `letterSpacing: fontSize * 0.2` |

## License

MIT License
