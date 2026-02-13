import 'package:flutter/material.dart';

class AppColors {
  final Color background;
  final Color card;
  final Color textPrimary;
  final Color textSecondary;
  final Color accent;
  final Color accentText;
  final Color shadow;

  const AppColors({
    required this.background,
    required this.card,
    required this.textPrimary,
    required this.textSecondary,
    required this.accent,
    required this.accentText,
    required this.shadow,
  });
}

class AppTheme {
  static AppColors colors = softNeutrals;

  static const softNeutrals = AppColors(
    background: Color(0xFFF9F8F6),
    card: Color(0xFFFFFFFF),
    textPrimary: Color(0xFF3C3C3B),
    textSecondary: Color(0xFF8A8A87),
    accent: Color(0xFF8FAE8B),
    accentText: Color(0xFFFFFFFF),
    shadow: Color(0x0D000000),
  );

  static const coolPastels = AppColors(
    background: Color(0xFFF4F2F9),
    card: Color(0xFFFFFFFF),
    textPrimary: Color(0xFF3B3B4F),
    textSecondary: Color(0xFF8E8EA0),
    accent: Color(0xFF9BB5D0),
    accentText: Color(0xFFFFFFFF),
    shadow: Color(0x0D000000),
  );

  static const earthyWarm = AppColors(
    background: Color(0xFFFAF6F1),
    card: Color(0xFFFFFFFF),
    textPrimary: Color(0xFF4A3F35),
    textSecondary: Color(0xFF9C8E82),
    accent: Color(0xFFBE9B7B),
    accentText: Color(0xFFFFFFFF),
    shadow: Color(0x0D000000),
  );

  static ThemeData get themeData => ThemeData(
        scaffoldBackgroundColor: colors.background,
        appBarTheme: AppBarTheme(
          backgroundColor: colors.background,
          foregroundColor: colors.textPrimary,
          elevation: 0,
          centerTitle: true,
          titleTextStyle: TextStyle(
            color: colors.textPrimary,
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
        textTheme: TextTheme(
          headlineMedium: TextStyle(
            color: colors.textPrimary,
            fontSize: 24,
            fontWeight: FontWeight.w600,
          ),
          titleLarge: TextStyle(
            color: colors.textPrimary,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
          titleMedium: TextStyle(
            color: colors.textPrimary,
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
          bodyMedium: TextStyle(
            color: colors.textSecondary,
            fontSize: 14,
          ),
          labelLarge: TextStyle(
            color: colors.accentText,
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
        colorScheme: ColorScheme.light(
          primary: colors.accent,
          surface: colors.card,
        ),
      );
}
