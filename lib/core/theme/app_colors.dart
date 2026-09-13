import 'package:flutter/material.dart';

abstract class AppColors {
  AppColors._();

  // Primary & Background Colors
  static const Color primary = Color(0xFF514EB7); // البنفسجي الأساسي
  static const Color background = Color(0xFFF6F6F6); // خلفية التطبيق

  // Neutral & Text Colors
  static const Color headline = Color(0xFFF6F6F6);
  static const Color black = Color(0xFF000000);
  static const Color navyBlue = Color(0xFF181D31);
  static const Color lightPurble = Color.fromARGB(255, 157, 155, 201);

  // Status & Utility Colors
  static const Color lightGreen = Color(0xFF00D261);
  static const Color red = Color(0xFFEC4242);
}
