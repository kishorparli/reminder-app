# Flutter Reminder App - Setup Guide

## Prerequisites

Before running this app, you need to install Flutter on your system. Follow these steps:

### 1. Install Flutter SDK

#### Windows:
1. Download Flutter SDK from: https://docs.flutter.dev/get-started/install/windows
2. Extract the downloaded zip to a location (e.g., `C:\flutter`)
3. Add Flutter to your PATH:
   - Open System Properties → Advanced → Environment Variables
   - Add `C:\flutter\bin` to the Path variable
4. Restart your terminal/PowerShell

#### macOS:
```bash
# Using Homebrew
brew install flutter

# Or download manually from: https://docs.flutter.dev/get-started/install/macos
```

#### Linux:
```bash
# Download and extract Flutter
wget https://storage.googleapis.com/flutter_infra_release/releases/stable/linux/flutter_linux_3.16.5-stable.tar.xz
tar xf flutter_linux_3.16.5-stable.tar.xz
export PATH="$PATH:`pwd`/flutter/bin"
```

### 2. Install Android Studio (for Android development)

1. Download from: https://developer.android.com/studio
2. Install Android Studio
3. Install Android SDK
4. Create an Android Virtual Device (AVD) for testing

### 3. Install Xcode (for iOS development - macOS only)

1. Install Xcode from the Mac App Store
2. Install iOS Simulator

### 4. Verify Flutter Installation

Open a new terminal and run:
```bash
flutter doctor
```

This will check your setup and tell you what's missing.

## Running the Reminder App

### 1. Navigate to the project directory
```bash
cd reminder-app
```

### 2. Install dependencies
```bash
flutter pub get
```

### 3. Run the app

#### On Android:
```bash
flutter run
```

#### On iOS (macOS only):
```bash
flutter run
```

#### On Web:
```bash
flutter run -d chrome
```

## Troubleshooting

### Common Issues:

1. **Flutter not found**: Make sure Flutter is in your PATH
2. **Android SDK not found**: Install Android Studio and Android SDK
3. **No devices connected**: 
   - For Android: Start an emulator or connect a physical device
   - For iOS: Start iOS Simulator or connect an iPhone

### Flutter Doctor Output

Run `flutter doctor` and fix any issues it reports:

```bash
flutter doctor -v
```

### Dependencies Issues

If you get dependency conflicts:
```bash
flutter clean
flutter pub get
```

## Project Structure

```
reminder-app/
├── lib/
│   ├── main.dart                 # App entry point
│   ├── models/
│   │   └── reminder.dart         # Reminder data model
│   ├── services/
│   │   ├── notification_service.dart  # Notification handling
│   │   └── reminder_service.dart      # Data persistence
│   ├── screens/
│   │   ├── home_screen.dart      # Main screen
│   │   └── add_reminder_screen.dart   # Add reminder form
│   └── widgets/
│       └── reminder_card.dart     # Individual reminder display
├── android/                      # Android-specific files
├── ios/                         # iOS-specific files
├── assets/
│   └── sounds/                  # Notification sound files
├── pubspec.yaml                 # Dependencies
└── README.md                    # Project documentation
```

## Features

- ✅ Daily reminders for any day of the week
- ✅ 9 predefined activities (Wake up, Gym, Breakfast, etc.)
- ✅ Time picker with clock widget
- ✅ Local notifications with sound
- ✅ Persistent storage
- ✅ Toggle reminders on/off
- ✅ Modern Material Design UI
- ✅ Activity-specific icons and colors

## Next Steps

1. Install Flutter following the guide above
2. Run `flutter doctor` to verify installation
3. Navigate to the project directory
4. Run `flutter pub get`
5. Run `flutter run` to start the app

## Support

If you encounter any issues:
1. Check the Flutter documentation: https://docs.flutter.dev/
2. Run `flutter doctor` to diagnose issues
3. Check the console output for error messages
