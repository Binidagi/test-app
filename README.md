# Perspective Lifestyle: Unified Web & Mobile Application

Welcome to the **Perspective Lifestyle** repository! This project is a hybrid application featuring a modern React/Vite web dashboard and a native Flutter mobile application that wraps the web experience with advanced offline and native capabilities.

## 🚀 Overview

This repository contains two primary components:
1.  **Web Dashboard (React)**: High-performance, responsive web application built with Vite, Tailwind CSS, and Shadcn UI.
2.  **Mobile Application (Flutter)**: Native mobile wrapper providing an "Offline-First" experience, local caching, and native integrations like geolocation and booking forms.

---

## 🏗️ Architecture

```mermaid
graph TD
    subgraph "Development Environment"
        Web[React Web App] -->|Builds to| Dist[dist/ folder]
        Dist -->|Synced to| FlutterAssets[mobile_app/assets/www/]
    end

    subgraph "Runtime Environment"
        Flutter[Flutter Native Shell]
        WebView[In-App WebView]
        NativeFeatures[Native Booking Form / GPS]
        
        Flutter --> WebView
        WebView -->|Loads| FlutterAssets
        Flutter --> NativeFeatures
    end
```

---

## 🛠️ Technologies Used

### Web
- **Build Tool**: Vite
- **Frontend Framework**: React 18
- **Styling**: Tailwind CSS, Shadcn UI
- **State management**: Tanstack Query
- **Validation**: Zod, React Hook Form

### Mobile
- **Framework**: Flutter
- **Capabilities**: Geolocation, WebView, Local Server (shelf), Persistence (shared_preferences), Native URL Launching.

---

## 💻 Getting Started

### Prerequisites
- [Node.js](https://nodejs.org/) (v18+)
- [Flutter SDK](https://docs.flutter.dev/get-started/install)
- [Android Studio](https://developer.android.com/studio) or Xcode (for iOS)

### Web Development
1. Install dependencies:
   ```bash
   npm install
   ```
2. Start development server:
   ```bash
   npm run dev
   ```

### Mobile Development
To get the latest web changes into your mobile app, run the unified sync script:
```bash
npm run build:mobile
```

Then, navigate to the `mobile_app` folder:
1. Fetch dependencies:
   ```bash
   cd mobile_app
   flutter pub get
   ```
2. Run the application:
   ```bash
   flutter run
   ```

---

## 📦 Deployment & APK Build

### Building the Mobile APK
1. Sync the latest web build:
   ```bash
   npm run build:mobile
   ```
2. Build the release APK:
   ```bash
   cd mobile_app
   flutter build apk --release
   ```
   The APK will be available at `mobile_app/build/app/outputs/flutter-apk/app-release.apk`.

---

## 🤝 Support

For more details on specific features:
- See the [Mobile App README](file:///C:/Users/Naddi%20FK/Downloads/remix-of-my-perspective-lifestyle-main/remix-of-my-perspective-lifestyle-main/mobile_app/README.md) for native details.
- Visit the [Lovable Project](https://lovable.dev/projects/7410f81b-8218-4f2d-bb32-1ba1f84eabb2) for visual editing.
