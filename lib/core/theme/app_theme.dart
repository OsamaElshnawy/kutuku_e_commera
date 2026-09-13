import 'package:flutter/material.dart';
import 'package:kutuku_e_commera/core/theme/app_colors.dart';
import 'package:kutuku_e_commera/core/theme/app_text_styles.dart';

abstract class AppTheme {
  AppTheme._();

  static ThemeData get lightTheme {
    const String baseTextTheme = 'Plus Jakarta Sans';

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: AppColors.background,
      fontFamily: baseTextTheme,

      // ضبط الألوان طبقاً لـ Material 3
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primary,
        primary: AppColors.primary,
        surface: AppColors.background,
      ),

      // ربط أنماط النصوص التي أنشأتها
      textTheme: TextTheme(
        headlineLarge: AppTextStyles.headingLarge(),
        headlineMedium: AppTextStyles.headingMedium(),
        headlineSmall: AppTextStyles.headingSmall(),
        bodyLarge: AppTextStyles.bodyLarge(),
        bodyMedium: AppTextStyles.bodyMedium(),
      ),
    );
  }
}
