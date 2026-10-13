import 'package:flutter/material.dart';
import 'package:kutuku_e_commera/core/theme/app_text_styles.dart';
import 'package:kutuku_e_commera/features/auth/presentation/widgets/custom_head_line.dart';

class RegisterHeader extends StatelessWidget {
  const RegisterHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 32),
        CustomHeadLine(
          headLine: 'Create Account',
          style: AppTextStyles.headingLarge(),
        ),
        const SizedBox(height: 8),
        CustomHeadLine(
          headLine: 'Start shopping with create your account',
          style: AppTextStyles.headingMedium(),
        ),
      ],
    );
  }
}
