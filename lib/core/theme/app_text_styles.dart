import 'package:flutter/material.dart';
import 'package:kutuku_e_commera/core/theme/app_colors.dart';

class AppTextStyles {
  AppTextStyles._();
  // --- Headings with PlusJakartasans ---
  static TextStyle headingLarge({Color color = AppColors.navyBlue}) =>
      TextStyle(
        fontFamily: 'PlusJakartasans',
        fontSize: 24,
        fontWeight: FontWeight.w700,
        color: color,
        height: 1.3,
      );
  static TextStyle headingMedium({Color color = AppColors.lightPurble}) =>
      TextStyle(
        fontFamily: 'PlusJakartasans',
        fontSize: 18,
        fontWeight: FontWeight.w700,
        color: color,
        height: 1.3,
      );
  static TextStyle headingSmall({Color color = AppColors.primary}) => TextStyle(
    fontFamily: 'PlusJakartasans',
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: color,
    height: 1.3,
  );
  // --- Body text----------
  static TextStyle bodyLarge({Color color = AppColors.navyBlue}) => TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w500,
    color: color,
    height: 1.5,
  );

  static TextStyle bodyMedium({Color color = AppColors.headline}) => TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: color,
    height: 1.5,
  );
  // ---- button text ----
  static TextStyle buttonText({Color color = AppColors.headline}) =>
      TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: color);
  static TextStyle buttonTextLight({Color color = AppColors.primary}) =>
      TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: color);
}
