import 'package:flutter/material.dart';
import 'package:kutuku_e_commera/core/theme/app_colors.dart';
import 'package:kutuku_e_commera/features/onboarding/data/models/onboarding_model.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class CustomPageIndicator extends StatelessWidget {
  const CustomPageIndicator({super.key, required this.pageController});

  final PageController pageController;

  @override
  Widget build(BuildContext context) {
    return SmoothPageIndicator(
      controller: pageController,
      count: OnboardingData.items.length,
      effect: const ExpandingDotsEffect(
        dotHeight: 6,
        dotWidth: 6,
        activeDotColor: AppColors.primary,
        dotColor: Colors.grey,
        expansionFactor: 3,
      ),
    );
  }
}
