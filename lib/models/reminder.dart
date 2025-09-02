import 'package:flutter/material.dart';

class Reminder {
  final String id;
  final String day;
  final TimeOfDay time;
  final String activity;
  final bool isActive;

  Reminder({
    required this.id,
    required this.day,
    required this.time,
    required this.activity,
    this.isActive = true,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'day': day,
      'time': '${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}',
      'activity': activity,
      'isActive': isActive,
    };
  }

  factory Reminder.fromJson(Map<String, dynamic> json) {
    final timeParts = json['time'].split(':');
    return Reminder(
      id: json['id'],
      day: json['day'],
      time: TimeOfDay(
        hour: int.parse(timeParts[0]),
        minute: int.parse(timeParts[1]),
      ),
      activity: json['activity'],
      isActive: json['isActive'] ?? true,
    );
  }

  Reminder copyWith({
    String? id,
    String? day,
    TimeOfDay? time,
    String? activity,
    bool? isActive,
  }) {
    return Reminder(
      id: id ?? this.id,
      day: day ?? this.day,
      time: time ?? this.time,
      activity: activity ?? this.activity,
      isActive: isActive ?? this.isActive,
    );
  }
}
