import 'package:flutter/material.dart';
import 'package:remider_app/models/reminder.dart';
import 'package:remider_app/screens/add_reminder_screen.dart';
import 'package:remider_app/services/notification_service.dart';
import 'package:remider_app/widgets/empty_state.dart';
import 'package:remider_app/widgets/reminder_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Reminder> _reminders = [];
  final NotificationService _notificationService = NotificationService();

  void _addReminder(Reminder reminder) {
    setState(() {
      _reminders.add(reminder);
    });
    _notificationService.scheduleNotification(reminder);
  }

  void _startAddNewReminder(BuildContext ctx) {
    showModalBottomSheet(
      context: ctx,
      builder: (_) {
        return GestureDetector(
          onTap: () {},
          child: const AddReminderScreen(),
          behavior: HitTestBehavior.opaque,
        );
      },
    ).then((newReminder) {
      if (newReminder == null) {
        return;
      }
      _addReminder(newReminder);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Reminders'),
      ),
      body: _reminders.isEmpty
          ? const EmptyState()
          : ListView.builder(
              itemCount: _reminders.length,
              itemBuilder: (ctx, index) {
                return ReminderCard(reminder: _reminders[index]);
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _startAddNewReminder(context),
        child: const Icon(Icons.add),
      ),
    );
  }
}
