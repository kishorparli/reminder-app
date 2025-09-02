import 'dart:io';
import 'dart:async';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:timezone/data/latest.dart' as tz;

class NotificationService {
  static final FlutterLocalNotificationsPlugin _notifications =
      FlutterLocalNotificationsPlugin();
  static final AudioPlayer _audioPlayer = AudioPlayer();
  static final Map<int, Timer> _desktopTimers = <int, Timer>{};

  static Future<void> initialize() async {
    tz.initializeTimeZones();

    // Only initialize plugin on mobile platforms
    if (Platform.isAndroid || Platform.isIOS) {
      const androidSettings = AndroidInitializationSettings('@mipmap/ic_launcher');
      const iosSettings = DarwinInitializationSettings(
        requestAlertPermission: true,
        requestBadgePermission: true,
        requestSoundPermission: true,
      );

      const initializationSettings = InitializationSettings(
        android: androidSettings,
        iOS: iosSettings,
      );

      await _notifications.initialize(
        initializationSettings,
        onDidReceiveNotificationResponse: _onNotificationTapped,
      );

      // Request permissions for Android 13+
      if (Platform.isAndroid) {
        await _notifications
            .resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>()
            ?.requestNotificationsPermission();
      }
    }
  }

  static void _onNotificationTapped(NotificationResponse response) {
    // Handle notification tap
    playSound();
  }

  static Future<void> scheduleReminder({
    required int id,
    required String title,
    required String body,
    required DateTime scheduledDate,
  }) async {
    // On desktop (Windows/Linux/macOS), use a simple Timer to chime
    if (!(Platform.isAndroid || Platform.isIOS)) {
      final Duration delay = scheduledDate.difference(DateTime.now());
      if (delay.isNegative) {
        return; // do not schedule past times
      }
      _desktopTimers[id]?.cancel();
      _desktopTimers[id] = Timer(delay, () async {
        await playSound();
      });
      return;
    }

    // Mobile notifications
    const androidDetails = AndroidNotificationDetails(
      'reminder_channel',
      'Reminders',
      channelDescription: 'Daily reminder notifications',
      importance: Importance.high,
      priority: Priority.high,
      sound: RawResourceAndroidNotificationSound('notification_sound'),
    );

    const iosDetails = DarwinNotificationDetails(
      sound: 'notification_sound.wav',
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    );

    const notificationDetails = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );

    await _notifications.zonedSchedule(
      id,
      title,
      body,
      tz.TZDateTime.from(scheduledDate, tz.local),
      notificationDetails,
      androidAllowWhileIdle: true,
      uiLocalNotificationDateInterpretation:
          UILocalNotificationDateInterpretation.absoluteTime,
    );
  }

  static Future<void> cancelReminder(int id) async {
    // Cancel desktop timer if exists
    _desktopTimers[id]?.cancel();
    _desktopTimers.remove(id);
    if (Platform.isAndroid || Platform.isIOS) {
      await _notifications.cancel(id);
    }
  }

  static Future<void> cancelAllReminders() async {
    // Cancel all desktop timers
    for (final timer in _desktopTimers.values) {
      timer.cancel();
    }
    _desktopTimers.clear();
    if (Platform.isAndroid || Platform.isIOS) {
      await _notifications.cancelAll();
    }
  }

  static Future<void> playSound() async {
    try {
      // Play a simple beep sound
      await _audioPlayer.play(AssetSource('sounds/notification_sound.wav'));
    } catch (e) {
      // If asset sound fails, play a system sound
      await _audioPlayer.play(AssetSource('sounds/beep.mp3'));
    }
  }

  static Future<void> stopSound() async {
    await _audioPlayer.stop();
  }

  static void dispose() {
    _audioPlayer.dispose();
  }
}
