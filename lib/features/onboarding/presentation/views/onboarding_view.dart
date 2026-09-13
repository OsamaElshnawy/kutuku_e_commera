import 'package:flutter/material.dart';
import 'package:kutuku_e_commera/features/onboarding/data/models/onboarding_model.dart';
import 'package:kutuku_e_commera/features/onboarding/widgets/custom_page_indicator.dart';
import 'package:kutuku_e_commera/features/onboarding/widgets/onboarding_body.dart';

class OnboardingView extends StatefulWidget {
  const OnboardingView({super.key});

  @override
  State<OnboardingView> createState() => _OnboardingViewState();
}

class _OnboardingViewState extends State<OnboardingView> {
  // ignore: unused_field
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
    return Scaffold(
      body: Stack(
        children: [
          Expanded(
            child: PageView.builder(
              controller: _pageController,
              itemCount: OnboardingData.item.length,
              onPageChanged: (index) {
                setState(() {
                  onLastPage = index == 2;
                });
              },
              itemBuilder: (context, index) {
                return OnboardingBody(
                  pageController: _pageController,
                  onboardingBody: OnboardingData.item[index],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
