import 'package:flutter/material.dart';
import 'package:kutuku_e_commera/core/theme/app_colors.dart';
import 'package:kutuku_e_commera/core/theme/app_text_styles.dart';
import 'package:kutuku_e_commera/features/auth/presentation/widgets/custom_head_line.dart';
import 'package:kutuku_e_commera/features/auth/presentation/widgets/custom_text_form_field.dart';
import 'package:kutuku_e_commera/features/onboarding/presentation/widgets/custom_button.dart';

class RegisterViewBody extends StatefulWidget {
  const RegisterViewBody({super.key});

  @override
  State<RegisterViewBody> createState() => _RegisterViewBodyState();
}

class _RegisterViewBodyState extends State<RegisterViewBody> {
  bool obscureText = true;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: 32),
            CustomHeadLine(
              headLine: 'Create Account',
              style: AppTextStyles.headingLarge(),
            ),
            SizedBox(height: 8),
            CustomHeadLine(
              headLine: 'Start learning with create your account',
              style: AppTextStyles.headingMedium(),
            ),
            SizedBox(height: 25),
            CustomHeadLine(
              headLine: 'Username',
              style: AppTextStyles.headingLarge(),
            ),
            SizedBox(height: 16),
            CustomTextFormField(
              prefixIcon: Icons.person,
              hintText: 'Create your username',
            ),
            SizedBox(height: 25),
            CustomHeadLine(
              headLine: 'Email or Phone Number',
              style: AppTextStyles.headingLarge(),
            ),
            SizedBox(height: 16),
            CustomTextFormField(
              prefixIcon: Icons.email,
              hintText: 'Enter your email or phone number',
            ),
            SizedBox(height: 25),
            CustomHeadLine(
              headLine: 'Password',
              style: AppTextStyles.headingLarge(),
            ),
            SizedBox(height: 16),
            CustomTextFormField(
              obscureText: obscureText,
              prefixIcon: Icons.lock_outline,
              suffixIcon: IconButton(
                icon: obscureText
                    ? Icon(Icons.visibility)
                    : Icon(Icons.visibility_off),
                onPressed: () {
                  setState(() {
                    obscureText = !obscureText;
                  });
                },
              ),
              hintText: 'Create your password',
            ),
            SizedBox(height: 25),
            CustomButton(
              buttonColor: AppColors.primary,
              buttonTitle: 'Create Account',
              textStyle: AppTextStyles.buttonText(color: Colors.white),
              onPressed: () {},
            ),
            SizedBox(height: 32),
            CustomHeadLine(
              headLine: 'Or using other method',
              style: AppTextStyles.headingMedium(),
              alignment: Alignment.center,
            ),
          ],
        ),
      ),
    );
  }
}
