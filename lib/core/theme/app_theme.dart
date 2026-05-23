import 'package:flutter/material.dart';

class AppTheme {
  static const Color accent = Color(0xFF5B7CFA);
  static const Color success = Color(0xFF6BCB77);
  static const Color danger = Color(0xFFFF5C7A);
  static const Color darkBackground = Color(0xFF181C28);
  static const Color darkSurface = Color(0xFF252A34);
  static const Color lightBackground = Color(0xFFF5F7FB);
  static const Color lightSurface = Colors.white;

  static ThemeData dark() {
    return _base(
      brightness: Brightness.dark,
      scaffold: darkBackground,
      surface: darkSurface,
      onSurface: Colors.white,
      muted: const Color(0xFF949BAA),
    );
  }

  static ThemeData light() {
    return _base(
      brightness: Brightness.light,
      scaffold: lightBackground,
      surface: lightSurface,
      onSurface: const Color(0xFF151925),
      muted: const Color(0xFF7A8294),
    );
  }

  static ThemeData _base({
    required Brightness brightness,
    required Color scaffold,
    required Color surface,
    required Color onSurface,
    required Color muted,
  }) {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: accent,
      brightness: brightness,
      surface: surface,
      onSurface: onSurface,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      scaffoldBackgroundColor: scaffold,
      colorScheme: colorScheme.copyWith(
        primary: accent,
        secondary: success,
        error: danger,
      ),
      fontFamily: 'Roboto',
      textTheme: TextTheme(
        headlineLarge: TextStyle(
          fontSize: 32,
          fontWeight: FontWeight.w800,
          color: onSurface,
          height: 1.1,
        ),
        headlineMedium: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.w800,
          color: onSurface,
        ),
        titleLarge: TextStyle(
          fontSize: 19,
          fontWeight: FontWeight.w700,
          color: onSurface,
        ),
        titleMedium: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w700,
          color: onSurface,
        ),
        bodyLarge: TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w500,
          color: onSurface,
        ),
        bodyMedium: TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w500,
          color: muted,
        ),
        labelMedium: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w700,
          color: muted,
        ),
      ),
    );
  }
}
