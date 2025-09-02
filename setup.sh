#!/bin/bash

echo "========================================"
echo "Flutter Reminder App Setup"
echo "========================================"
echo

echo "Checking if Flutter is installed..."
if ! command -v flutter &> /dev/null; then
    echo "Flutter is not installed or not in PATH"
    echo
    echo "Please install Flutter first:"
    echo "macOS: brew install flutter"
    echo "Linux: Download from https://docs.flutter.dev/get-started/install/linux"
    echo "Windows: Download from https://docs.flutter.dev/get-started/install/windows"
    echo
    exit 1
fi

echo "Flutter is installed!"
echo

echo "Running flutter doctor..."
flutter doctor
echo

echo "Installing dependencies..."
flutter pub get
if [ $? -ne 0 ]; then
    echo "Failed to install dependencies"
    exit 1
fi

echo
echo "Dependencies installed successfully!"
echo

echo "Checking for connected devices..."
flutter devices
echo

echo "Setup complete! You can now run the app with:"
echo "flutter run"
echo
