import 'package:flutter/material.dart';
import 'package:kutuku_e_commera/core/theme/app_colors.dart';
import 'package:kutuku_e_commera/core/theme/app_text_styles.dart';

class SuccessBottomSheet extends StatelessWidget {
  const SuccessBottomSheet({super.key, required this.onGoToHome});

  final VoidCallback onGoToHome;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Drag Handle
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: Colors.grey.shade300,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 32),

          // Success Green Icon
          Container(
            width: 100,
            height: 100,
            decoration: const BoxDecoration(
              color: Color(0xFFE8F9EE),
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Container(
                width: 70,
                height: 70,
                decoration: const BoxDecoration(
                  color: Color(0xFF00C853),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.check, color: Colors.white, size: 40),
              ),
            ),
          ),
          const SizedBox(height: 24),

          // Title
          Text(
            'Register Success',
            style: AppTextStyles.headingLarge().copyWith(
              fontSize: 20,
              color: const Color(0xFF252638),
            ),
          ),
          const SizedBox(height: 12),

          // Subtitle
          Text(
            'Congratulation! your account already created.\nPlease login to get amazing experience.',
            textAlign: TextAlign.center,
            style: AppTextStyles.headingMedium().copyWith(
              fontSize: 13,
              color: const Color(0xFFA7A8B5),
              height: 1.5,
            ),
          ),
          const SizedBox(height: 32),

          // Go to Homepage Button
          SizedBox(
            width: double.infinity,
            height: 54,
            child: ElevatedButton(
              onPressed: onGoToHome,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(28),
                ),
              ),
              child: const Text(
                'Go to Homepage',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
            ),
          ),
        ],
      ),
    );
  }
}