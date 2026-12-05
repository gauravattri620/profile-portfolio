import 'package:flutter/material.dart';

import 'app_colors.dart';

abstract final class AppTheme {
  static ThemeData get dark {
    return ThemeData(
      brightness: Brightness.dark,
      fontFamily: AppText.family,
      scaffoldBackgroundColor: AppColors.background,
      colorScheme: const ColorScheme.dark(
        primary: AppColors.accent,
        onPrimary: AppColors.onAccent,
        secondary: AppColors.accentDeep,
        surface: AppColors.surface,
        onSurface: AppColors.textPrimary,
      ),
    );
  }
}

abstract final class AppText {
  static const family = 'Outfit';

  static TextStyle heading(double size) => TextStyle(
    fontFamily: family,
    fontSize: size,
    fontWeight: FontWeight.w700,
    color: AppColors.textPrimary,
    height: 1.1,
    letterSpacing: -size * 0.02,
  );

  static TextStyle body({
    double size = 16,
    Color color = AppColors.textSecondary,
  }) =>
      TextStyle(fontFamily: family, fontSize: size, color: color, height: 1.7);

  static TextStyle label({double size = 14, Color color = AppColors.accent}) =>
      TextStyle(
        fontFamily: family,
        fontSize: size,
        color: color,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.3,
      );
}
