import 'package:flutter/material.dart';

class AppTheme {
  static const Color darkGreen = Color(0xFF06362D);
  static const Color midGreen = Color(0xFF155332);
  static const Color vanilla = Color(0xFFDEE2B1);
  static const Color gold = Color(0xFFFFD500);
  static const Color goldenRod = Color(0xFFD1A505);

  static ThemeData get themeData {
    return ThemeData(
      useMaterial3: true,
      fontFamily: 'Inter',
      colorScheme: ColorScheme.light(
        primary: midGreen,
        secondary: gold,
        onPrimary: Colors.white,
        onSecondary: Colors.white,
        background: Colors.grey.shade50,
        surface: Colors.white,
        primaryContainer: darkGreen,
      ),
      scaffoldBackgroundColor: Colors.grey.shade50,
      appBarTheme: const AppBarTheme(
        backgroundColor: darkGreen,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
      ),
      cardTheme: const CardThemeData(
        elevation: 6,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(12)),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(vertical: 16),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
