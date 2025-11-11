// The main entry point of the application.
import 'package:flutter/material.dart';
import 'screens/gallery_screen.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Photo Gallery App',
      theme: AppTheme.lightTheme,
      home: const GalleryScreen(),
    );
  }
}
