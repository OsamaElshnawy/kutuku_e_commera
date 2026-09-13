import 'package:flutter/material.dart';
import 'package:kutuku_e_commera/core/theme/app_colors.dart';
import 'package:kutuku_e_commera/core/theme/app_text_styles.dart';
import 'package:kutuku_e_commera/features/onboarding/data/models/onboarding_model.dart';
import 'package:kutuku_e_commera/features/onboarding/widgets/custom_button.dart';
import 'package:kutuku_e_commera/features/onboarding/widgets/custom_page_indicator.dart';

class OnboardingBody extends StatelessWidget {
  const OnboardingBody({
    super.key,
    required this.pageController,
    required this.onboardingBody,
  });
  final PageController pageController;
  final OnboardingModel onboardingBody;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(42),
            child: Image.asset(
              onboardingBody.image,
              height: MediaQuery.heightOf(context) * 0.54,
              width: MediaQuery.widthOf(context) * 0.39,

              fit: BoxFit.fill,
            ),
          ),
          const SizedBox(height: 32),
          Text(
            onboardingBody.title,
            style: AppTextStyles.headingLarge(),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 32),
          Text(
            onboardingBody.description,
            style: AppTextStyles.headingMedium(),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 32),
          CustomPageIndicator(pageController: pageController),
          const SizedBox(height: 16),

          CustomButton(
            buttonColor: AppColors.primary,
            buttonTitle: 'Create Account',
            textStyle: AppTextStyles.buttonText(),
          ),
          const SizedBox(height: 16),

          CustomButton(
            buttonColor: AppColors.background,
            buttonTitle: 'Already Have an account?',
            textStyle: AppTextStyles.buttonTextLight(),
          ),
        ],
      ),
    );
  }
}
