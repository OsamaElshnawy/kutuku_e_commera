import 'package:flutter/material.dart';
import 'package:kutuku_e_commera/core/theme/app_colors.dart';
import 'package:kutuku_e_commera/core/theme/app_text_styles.dart';
import 'package:kutuku_e_commera/features/auth/presentation/views/login_view.dart';
import 'package:kutuku_e_commera/features/auth/presentation/views/register_view.dart';
import 'package:kutuku_e_commera/features/onboarding/data/models/onboarding_model.dart';
import 'package:kutuku_e_commera/features/onboarding/presentation/widgets/custom_button.dart';
import 'package:kutuku_e_commera/features/onboarding/presentation/widgets/onboarding_body.dart';

class OnboardingView extends StatefulWidget {
  const OnboardingView({super.key});

  @override
  State<OnboardingView> createState() => _OnboardingViewState();
}

class _OnboardingViewState extends State<OnboardingView> {
  late PageController _pageController;
  bool onLastPage = false;

  @override
  void initState() {
    _pageController = PageController(initialPage: 0);
    super.initState();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Scaffold(
        body: Column(
          children: [
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: OnboardingData.items.length,
                onPageChanged: (index) {
                  setState(() {
                    onLastPage = index == OnboardingData.items.length - 1;
                  });
                },
                itemBuilder: (context, index) {
                  return OnboardingBody(
                    pageController: _pageController,
                    onboardingBody: OnboardingData.items[index],
                  );
                },
              ),
            ),
            const SizedBox(height: 24),
            CustomButton(
              buttonColor: AppColors.primary,
              buttonTitle: 'Create Account',
              textStyle: AppTextStyles.buttonText(color: Colors.white),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const RegisterView()),
                );
              },
            ),
            const SizedBox(height: 12),
            CustomButton(
              buttonColor: AppColors.background,
              buttonTitle: 'Already Have an Account?',
              textStyle: AppTextStyles.buttonTextLight(),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const LoginView()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
