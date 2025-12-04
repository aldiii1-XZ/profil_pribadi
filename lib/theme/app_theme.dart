import 'package:flutter/material.dart';

class AppColors {
  static const Color accent = Color(0xfff0b429);
  static const Color accent2 = Color(0xff3ec7e0);
  static const Color background = Color(0xff0d1b2a);
  static const Color ink = Color(0xff0b132b);
  static const Color textPrimary = Color(0xffe9edf5);
  static const Color textMuted = Color(0xffd1d7e6);
  static const Color textSubtle = Color(0xffc8d0e0);
  static const Color textLabel = Color(0xff9fb3c8);
  static const Color stroke = Color(0x40ffffff);
}

class AppTheme {
  const AppTheme._();

  static ThemeData dark() {
    return ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppColors.background,
      colorScheme: const ColorScheme.dark(
        primary: AppColors.accent,
        secondary: AppColors.accent2,
        surface: AppColors.background,
      ),
      textTheme: const TextTheme(
        headlineMedium: TextStyle(
          fontWeight: FontWeight.w700,
          letterSpacing: -0.5,
        ),
        titleLarge: TextStyle(fontWeight: FontWeight.w700),
        titleMedium: TextStyle(fontWeight: FontWeight.w600),
        bodyLarge: TextStyle(color: AppColors.textMuted),
        bodyMedium: TextStyle(color: AppColors.textSubtle),
      ),
      cardTheme: CardThemeData(
        color: const Color(0xAA101b2f),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
          side: const BorderSide(color: AppColors.stroke),
        ),
        elevation: 8,
        shadowColor: Colors.black.withAlpha(115),
      ),
    );
  }
}
