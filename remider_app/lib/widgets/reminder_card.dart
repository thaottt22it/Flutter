import 'package:flutter/material.dart';
import 'package:remider_app/models/reminder.dart';
import 'package:remider_app/services/time_utils.dart';

class ReminderCard extends StatelessWidget {
  final Reminder reminder;

  const ReminderCard({Key? key, required this.reminder}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      child: ListTile(
        title: Text(
          reminder.title,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        subtitle: Text(
          TimeUtils.formatDateTime(reminder.dateTime),
          style: const TextStyle(fontSize: 16),
        ),
      ),
    );
  }
}
