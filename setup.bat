@echo off
echo ========================================
echo Flutter Reminder App Setup
echo ========================================
echo.

echo Checking if Flutter is installed...
flutter --version >nul 2>&1
if %errorlevel% neq 0 (
    echo Flutter is not installed or not in PATH
    echo.
    echo Please install Flutter first:
    echo 1. Download from: https://docs.flutter.dev/get-started/install/windows
    echo 2. Extract to C:\flutter
    echo 3. Add C:\flutter\bin to your PATH
    echo 4. Restart this script
    echo.
    pause
    exit /b 1
)

echo Flutter is installed!
echo.

echo Running flutter doctor...
flutter doctor
echo.

echo Installing dependencies...
flutter pub get
if %errorlevel% neq 0 (
    echo Failed to install dependencies
    pause
    exit /b 1
)

echo.
echo Dependencies installed successfully!
echo.

echo Checking for connected devices...
flutter devices
echo.

echo Setup complete! You can now run the app with:
echo flutter run
echo.
pause
