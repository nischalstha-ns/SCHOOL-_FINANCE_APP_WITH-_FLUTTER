# School Finance App

A cross-platform Flutter application for managing school finances, supporting all devices and platforms.

## Supported Platforms

- ✅ Android
- ✅ iOS  
- ✅ Web
- ✅ Windows
- ✅ macOS
- ✅ Linux

## Setup Instructions

### Prerequisites
- Flutter SDK (3.10.0 or higher)
- Dart SDK (3.0.0 or higher)

### Installation

1. **Get dependencies:**
   ```bash
   flutter pub get
   ```

2. **Run on different platforms:**

   **Mobile (Android/iOS):**
   ```bash
   flutter run
   ```

   **Web:**
   ```bash
   flutter run -d web-server --web-port 8080
   ```

   **Windows:**
   ```bash
   flutter run -d windows
   ```

   **macOS:**
   ```bash
   flutter run -d macos
   ```

   **Linux:**
   ```bash
   flutter run -d linux
   ```

### Build for Production

**Android APK:**
```bash
flutter build apk --release
```

**Web:**
```bash
flutter build web --release
```

**Windows:**
```bash
flutter build windows --release
```

## Features

- Responsive design that adapts to all screen sizes
- Cross-platform state management
- Material Design 3 UI
- Platform-specific navigation (drawer for mobile, sidebar for desktop)
- Scalable architecture with Provider pattern

## Project Structure

```
lib/
├── main.dart              # App entry point
├── screens/               # UI screens
│   └── home_screen.dart   # Main dashboard
└── providers/             # State management
    └── finance_provider.dart
```