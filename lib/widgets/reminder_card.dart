import 'package:flutter/material.dart';
import '../models/reminder.dart';

class ReminderCard extends StatelessWidget {
  final Reminder reminder;
  final VoidCallback onDelete;
  final VoidCallback onToggle;

  const ReminderCard({
    super.key,
    required this.reminder,
    required this.onDelete,
    required this.onToggle,
  });

  IconData _getActivityIcon(String activity) {
    switch (activity.toLowerCase()) {
      case 'wake up':
        return Icons.wb_sunny;
      case 'go to gym':
        return Icons.fitness_center;
      case 'breakfast':
        return Icons.breakfast_dining;
      case 'meetings':
        return Icons.meeting_room;
      case 'lunch':
        return Icons.lunch_dining;
      case 'quick nap':
        return Icons.bedtime;
      case 'go to library':
        return Icons.local_library;
      case 'dinner':
        return Icons.dinner_dining;
      case 'go to sleep':
        return Icons.bed;
      default:
        return Icons.alarm;
    }
  }

  Color _getActivityColor(String activity) {
    switch (activity.toLowerCase()) {
      case 'wake up':
        return Colors.orange;
      case 'go to gym':
        return Colors.red;
      case 'breakfast':
        return Colors.amber;
      case 'meetings':
        return Colors.blue;
      case 'lunch':
        return Colors.green;
      case 'quick nap':
        return Colors.purple;
      case 'go to library':
        return Colors.indigo;
      case 'dinner':
        return Colors.teal;
      case 'go to sleep':
        return Colors.deepPurple;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 3,
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: _getActivityColor(reminder.activity),
          child: Icon(
            _getActivityIcon(reminder.activity),
            color: Colors.white,
          ),
        ),
        title: Text(
          reminder.activity,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: reminder.isActive ? Colors.black : Colors.grey,
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${reminder.day} at ${reminder.time.format(context)}',
              style: TextStyle(
                color: reminder.isActive ? Colors.black54 : Colors.grey,
              ),
            ),
            const SizedBox(height: 4),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: BoxDecoration(
                color: reminder.isActive ? Colors.green : Colors.grey,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                reminder.isActive ? 'Active' : 'Inactive',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Switch(
              value: reminder.isActive,
              onChanged: (_) => onToggle(),
              activeColor: Colors.green,
            ),
            IconButton(
              icon: const Icon(Icons.delete, color: Colors.red),
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: const Text('Delete Reminder'),
                    content: Text(
                      'Are you sure you want to delete the reminder for "${reminder.activity}"?',
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text('Cancel'),
                      ),
                      TextButton(
                        onPressed: () {
                          Navigator.pop(context);
                          onDelete();
                        },
                        child: const Text(
                          'Delete',
                          style: TextStyle(color: Colors.red),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
