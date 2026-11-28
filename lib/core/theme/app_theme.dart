import 'package:flutter/material.dart';

/// Palet warna dan tema global aplikasi (nuansa kopi).
class AppColors {
  AppColors._();

  static const espresso = Color(0xFF3E2723);
  static const mocha = Color(0xFF6F4E37);
  static const caramel = Color(0xFFD98E04);
  static const cream = Color(0xFFFAF3EB);
  static const latte = Color(0xFFE9D8C4);
  static const textMuted = Color(0xFF8D7B6F);
}

class AppTheme {
  AppTheme._();

  static ThemeData get light {
    final scheme = ColorScheme.fromSeed(
      seedColor: AppColors.mocha,
      primary: AppColors.mocha,
      secondary: AppColors.caramel,
      surface: Colors.white,
      brightness: Brightness.light,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: AppColors.cream,
      textTheme: const TextTheme(
        headlineSmall: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.w800,
          color: AppColors.espresso,
        ),
        titleMedium: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w700,
          color: AppColors.espresso,
        ),
        bodyMedium: TextStyle(fontSize: 13, color: AppColors.textMuted),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: AppColors.espresso,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}
