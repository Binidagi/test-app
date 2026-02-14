# Mobile App Build Instructions

Since the Flutter SDK is not installed in this environment, I have prepared the source code for you. Follow these steps to build the APK:

## Prerequisites
- Install [Flutter SDK](https://docs.flutter.dev/get-started/install)
- Android Studio / Android SDK

## Steps to Build
1.  Open a terminal in this `mobile_app` folder.
2.  Run the following command to scaffold the native Android/iOS project files (this will respect the existing `lib` and `pubspec.yaml`):
    ```bash
    flutter create .
    ```
3.  **Important**: Open `android/app/src/main/AndroidManifest.xml` and ensure these permissions are present (I created the file, but `flutter create` might warn about it):
    ```xml
    <uses-permission android:name="android.permission.INTERNET"/>
    <uses-permission android:name="android.permission.ACCESS_NETWORK_STATE"/>
    ```
    Also ensure `android:usesCleartextTraffic="true"` is in the `<application>` tag if you want shortcuts to work in dev mode with localhost, though strictly the assets are local so it's fine.

4.  Get dependencies:
    ```bash
    flutter pub get
    ```

5.  Build the APK:
    ```bash
    flutter build apk --release
    ```

## Features Implemented
- **WebView**: Wraps your web app (assets bundled in `assets/www`).
- **Offline-First**: Loads the local HTML/CSS/JS bundles.
- **Book Now Overlay**: Native FloatingActionButton leading to a native Form.
- **Booking Form**: Name, Phone, Date, Time, Location.
- **Geolocation**: "Get Location" button to auto-fill current coordinates (requires permission).
- **Smart Links**: Handles `tel:`, `mailto:`, and external links (like Maps) natively.
- **Backend Sync**: POSTs to API if online, queues locally if offline.
- **Permissions**: Configured for Camera, Storage, and Location access.

## 🎨 Fast Polish (Optional)

I have configured a native splash screen using your `favicon.ico`. To generate it, run:

```bash
dart run flutter_native_splash:create
```

This will replace the default white launch screen with your logo.

## 🔧 Troubleshooting

### Error: "Target of URI doesn't exist: 'package:flutter/...'"

This means Flutter packages haven't been downloaded yet. **Solution:**

```bash
flutter pub get
```

This downloads all dependencies from `pubspec.yaml`. Run this command:
- After `flutter create .`
- After modifying `pubspec.yaml`
- When you see red underlines in the IDE

### Error: "The function 'runApp' isn't defined"

Same root cause as above. Run `flutter pub get` to resolve.
