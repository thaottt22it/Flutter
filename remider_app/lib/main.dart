import 'package:flutter/material.dart';
// import 'package:flutter_timezone/flutter_timezone.dart'; // No longer needed
import 'package:remider_app/screens/home_screen.dart';
import 'package:remider_app/services/notification_service.dart';
import 'package:remider_app/theme/app_theme.dart';
import 'package:timezone/data/latest.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await _configureLocalTimeZone();
  await NotificationService().init();
  runApp(const MyApp());
}

Future<void> _configureLocalTimeZone() async {
  tz.initializeTimeZones();
  // Set the timezone to Vietnam (Ho Chi Minh City)
  const String timeZoneName = 'Asia/Ho_Chi_Minh';
  tz.setLocalLocation(tz.getLocation(timeZoneName));
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Reminder App',
      theme: AppTheme.lightTheme,
      home: const HomeScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
