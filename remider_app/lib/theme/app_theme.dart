import 'package:flutter/material.dart';

class AppTheme {
  // The main theme for the application.
  static ThemeData get lightTheme {
    return ThemeData(
      // Primary color swatch.
      primarySwatch: Colors.blue,
      // Visual density for the UI.
      visualDensity: VisualDensity.adaptivePlatformDensity,
      // App bar theme.
      appBarTheme: const AppBarTheme(
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.black,
      ),
      // Floating action button theme.
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      // Elevated button theme
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
        ),
      ),
    );
  }
}
