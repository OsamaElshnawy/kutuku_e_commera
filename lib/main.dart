import 'package:flutter/material.dart';
import 'package:kutuku_e_commera/core/theme/app_theme.dart';
import 'package:kutuku_e_commera/features/onboarding/presentation/views/onboarding_view.dart';

void main() {
  runApp(const Kutuku());
}

class Kutuku extends StatelessWidget {
  const Kutuku({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Kutuku',
      theme: AppTheme.lightTheme,
      home: const OnboardingView(),
    );
  }
}
