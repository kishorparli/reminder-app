# Daily Reminder App

A Flutter application that helps you set daily reminders for various activities throughout the week. The app features a clean, intuitive interface with dropdown selections for day, time, and activity.

## Features

- **Daily Reminders**: Set reminders for any day of the week
- **Activity Selection**: Choose from 9 predefined daily activities:
  - Wake up
  - Go to gym
  - Breakfast
  - Meetings
  - Lunch
  - Quick nap
  - Go to library
  - Dinner
  - Go to sleep
- **Time Picker**: Easy-to-use clock widget for selecting reminder times
- **Local Notifications**: Receive notifications with sound/chime when reminders are due
- **Persistent Storage**: Reminders are saved locally and persist between app sessions
- **Toggle Functionality**: Enable/disable reminders without deleting them
- **Modern UI**: Clean Material Design interface with activity-specific icons and colors

## Screenshots

The app includes:
- Home screen with list of all reminders
- Add reminder screen with dropdown selections
- Individual reminder cards with toggle and delete options

## Setup Instructions

### Prerequisites

- Flutter SDK (version 3.0.0 or higher)
- Dart SDK
- Android Studio / VS Code with Flutter extensions
- Android device or emulator

### Installation

1. **Clone or download the project**
   ```bash
   git clone <repository-url>
   cd reminder-app
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the app**
   ```bash
   flutter run
   ```

### Adding Sound Files (Optional)

For custom notification sounds:

1. Place your notification sound files in:
   - `assets/sounds/notification_sound.wav` (for general use)
   - `assets/sounds/beep.mp3` (fallback sound)
   - `android/app/src/main/res/drawable/notification_sound.wav` (Android-specific)

2. The app will use system sounds if custom files are not provided.

## Usage

### Adding a Reminder

1. Tap the "+" button on the home screen
2. Select the day of the week from the dropdown
3. Tap the time field to open the clock picker
4. Choose an activity from the dropdown list
5. Review the preview and tap "Save Reminder"

### Managing Reminders

- **Toggle**: Use the switch on each reminder card to enable/disable
- **Delete**: Tap the delete icon to remove a reminder
- **Refresh**: Use the refresh button in the app bar to reschedule all reminders

### Notifications

- The app will send local notifications when reminders are due
- Notifications include the activity name and a sound/chime
- Tap notifications to play the reminder sound

## Technical Details

### Dependencies

- `flutter_local_notifications`: For local notifications
- `audioplayers`: For sound playback
- `timezone`: For timezone handling
- `shared_preferences`: For local data storage
- `uuid`: For generating unique reminder IDs

### Architecture

- **Models**: `Reminder` class for data structure
- **Services**: 
  - `NotificationService`: Handles notifications and audio
  - `ReminderService`: Manages reminder data and persistence
- **Screens**: 
  - `HomeScreen`: Main screen with reminder list
  - `AddReminderScreen`: Form for creating new reminders
- **Widgets**: `ReminderCard`: Individual reminder display component

### Permissions

The app requires the following permissions:
- `RECEIVE_BOOT_COMPLETED`: For notifications after device restart
- `VIBRATE`: For notification vibration
- `POST_NOTIFICATIONS`: For sending notifications
- `SCHEDULE_EXACT_ALARM`: For precise alarm scheduling

## Troubleshooting

### Common Issues

1. **Notifications not working**: Ensure notification permissions are granted
2. **Sound not playing**: Check if device is not on silent mode
3. **Reminders not persisting**: Verify app has storage permissions

### Debug Mode

Run the app in debug mode for detailed logs:
```bash
flutter run --debug
```

## Contributing

Feel free to submit issues and enhancement requests!

## License

This project is open source and available under the MIT License.
