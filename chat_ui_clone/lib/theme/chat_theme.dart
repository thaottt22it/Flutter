// lib/theme/chat_theme.dart

// Comment explaining the purpose of this file.
// This file defines the visual theme for the chat application, including colors and text styles.

import 'package:flutter/material.dart';

class ChatTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      primaryColor: Colors.blue,
      colorScheme: ColorScheme.fromSwatch(
        primarySwatch: Colors.blue,
      ).copyWith(
        secondary: Colors.pink,
      ),
      scaffoldBackgroundColor: Colors.white,
      fontFamily: 'Roboto', // Example font
      textTheme: const TextTheme(
        bodyLarge: TextStyle(fontSize: 16.0),
      ),
    );
  }
}
