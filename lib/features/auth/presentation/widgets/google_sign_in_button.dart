import 'package:flutter/material.dart';
import 'package:kutuku_e_commera/core/theme/app_colors.dart';
import 'package:kutuku_e_commera/core/theme/app_text_styles.dart';

class GoogleSignInButton extends StatelessWidget {
  const GoogleSignInButton({super.key, required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 56, // الارتفاع القياسي المناسب للشاشات
      width: double.infinity,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.background,
          foregroundColor: AppColors.navyBlue,
          elevation: 1,
          shadowColor: Colors.black12,
          side: const BorderSide(color: Color(0xFFF0F0F0)),
          shape: const StadiumBorder(),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset('assets/images/google.png', width: 24, height: 24),
            const SizedBox(width: 14),
            Text(
              'Sign In with Google',
              style: AppTextStyles.headingMedium().copyWith(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: AppColors.navyBlue,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
