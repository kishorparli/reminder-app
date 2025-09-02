import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/reminder.dart';
import 'notification_service.dart';

class ReminderService {
  static const String _storageKey = 'reminders';
  static final List<Reminder> _reminders = [];

  static List<Reminder> get reminders => List.unmodifiable(_reminders);

  static Future<void> loadReminders() async {
    final prefs = await SharedPreferences.getInstance();
    final remindersJson = prefs.getStringList(_storageKey) ?? [];
    
    _reminders.clear();
    for (final jsonString in remindersJson) {
      try {
        final json = jsonDecode(jsonString);
        _reminders.add(Reminder.fromJson(json));
      } catch (e) {
        // Skip invalid reminders
        continue;
      }
    }
  }

  static Future<void> saveReminders() async {
    final prefs = await SharedPreferences.getInstance();
    final remindersJson = _reminders.map((r) => jsonEncode(r.toJson())).toList();
    await prefs.setStringList(_storageKey, remindersJson);
  }

  static Future<void> addReminder(Reminder reminder) async {
    _reminders.add(reminder);
    await saveReminders();
    await _scheduleReminder(reminder);
  }

  static Future<void> updateReminder(Reminder reminder) async {
    final index = _reminders.indexWhere((r) => r.id == reminder.id);
    if (index != -1) {
      _reminders[index] = reminder;
      await saveReminders();
      await _scheduleReminder(reminder);
    }
  }

  static Future<void> deleteReminder(String id) async {
    _reminders.removeWhere((r) => r.id == id);
    await saveReminders();
    await NotificationService.cancelReminder(id.hashCode);
  }

  static Future<void> toggleReminder(String id) async {
    final index = _reminders.indexWhere((r) => r.id == id);
    if (index != -1) {
      final reminder = _reminders[index];
      final updatedReminder = reminder.copyWith(isActive: !reminder.isActive);
      _reminders[index] = updatedReminder;
      await saveReminders();
      
      if (updatedReminder.isActive) {
        await _scheduleReminder(updatedReminder);
      } else {
        await NotificationService.cancelReminder(id.hashCode);
      }
    }
  }

  static Future<void> _scheduleReminder(Reminder reminder) async {
    if (!reminder.isActive) return;

    final now = DateTime.now();
    final dayOfWeek = _getDayOfWeek(reminder.day);
    final scheduledTime = TimeOfDay(hour: reminder.time.hour, minute: reminder.time.minute);
    
    DateTime scheduledDate = DateTime(
      now.year,
      now.month,
      now.day,
      scheduledTime.hour,
      scheduledTime.minute,
    );

    // Adjust to next occurrence of the selected day
    while (scheduledDate.weekday != dayOfWeek || scheduledDate.isBefore(now)) {
      scheduledDate = scheduledDate.add(const Duration(days: 1));
    }

    await NotificationService.scheduleReminder(
      id: reminder.id.hashCode,
      title: 'Reminder: ${reminder.activity}',
      body: 'Time for ${reminder.activity.toLowerCase()}!',
      scheduledDate: scheduledDate,
    );
  }

  static int _getDayOfWeek(String day) {
    switch (day.toLowerCase()) {
      case 'monday':
        return DateTime.monday;
      case 'tuesday':
        return DateTime.tuesday;
      case 'wednesday':
        return DateTime.wednesday;
      case 'thursday':
        return DateTime.thursday;
      case 'friday':
        return DateTime.friday;
      case 'saturday':
        return DateTime.saturday;
      case 'sunday':
        return DateTime.sunday;
      default:
        return DateTime.monday;
    }
  }

  static Future<void> scheduleAllReminders() async {
    for (final reminder in _reminders) {
      if (reminder.isActive) {
        await _scheduleReminder(reminder);
      }
    }
  }

  static Future<void> clearAllReminders() async {
    _reminders.clear();
    await saveReminders();
    await NotificationService.cancelAllReminders();
  }
}
