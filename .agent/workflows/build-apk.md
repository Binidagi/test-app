---
description: Build the Flutter APK for the mobile app
---

# Build Flutter APK Workflow

This workflow guides you through building the Android APK for the mobile application.

## Prerequisites

Before running this workflow, ensure you have:
1. **Flutter SDK** installed - Download from https://docs.flutter.dev/get-started/install/windows
2. **Android Studio** or **Android SDK** command-line tools installed
3. **Flutter added to your system PATH**

Verify Flutter installation by running:
```bash
flutter --version
```

## Build Steps

### 1. Navigate to the mobile app directory
```bash
cd mobile_app
```

### 2. Initialize Flutter project structure
This command will scaffold the native Android/iOS project files while respecting the existing `lib` and `pubspec.yaml`:
```bash
flutter create .
```

### 3. Verify Android permissions
Open `android/app/src/main/AndroidManifest.xml` and ensure these permissions are present:
```xml
<uses-permission android:name="android.permission.INTERNET"/>
<uses-permission android:name="android.permission.ACCESS_NETWORK_STATE"/>
```

### 4. Install dependencies
```bash
flutter pub get
```

### 5. Verify Flutter setup
```bash
flutter doctor
```
This will check if all required tools are properly installed.

### 6. Build the release APK
// turbo
```bash
flutter build apk --release
```

### 7. Locate the built APK
The APK will be located at:
```
mobile_app/build/app/outputs/flutter-apk/app-release.apk
```

## Features Included

The built APK includes:
- **WebView**: Wraps your web app with assets bundled in `assets/www`
- **Offline-First**: Loads local HTML/CSS/JS bundles
- **Book Now Button**: Native FloatingActionButton with booking form
- **Booking Form**: Captures Name, Phone, Date, Time, Location
- **Backend Sync**: POSTs to API when online, queues locally when offline

## Troubleshooting

If you encounter issues:
- Run `flutter doctor` to diagnose setup problems
- Ensure Android SDK is properly installed
- Check that Flutter is in your system PATH
- Try `flutter clean` followed by `flutter pub get` if dependencies fail
