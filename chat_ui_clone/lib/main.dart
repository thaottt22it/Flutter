// lib/main.dart

// Comment explaining the purpose of this file.
// This is the main entry point of the Flutter application.

import 'package:flutter/material.dart';
import 'screens/chat_screen.dart';
import 'theme/chat_theme.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Chat UI',
      theme: ChatTheme.lightTheme,
      home: const ChatScreen(),
    );
  }
}
