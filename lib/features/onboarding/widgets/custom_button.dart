import 'package:flutter/material.dart';
import 'package:kutuku_e_commera/core/theme/app_colors.dart';
import 'package:kutuku_e_commera/core/theme/app_text_styles.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    required this.buttonColor,
    required this.buttonTitle,
    required this.textStyle,
  });
  // final VoidCallback onPressed;
  final Color buttonColor;
  final String buttonTitle;
  final TextStyle textStyle;
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () {},
      style: ButtonStyle(
        textStyle: WidgetStateProperty.all(AppTextStyles.buttonText()),
        backgroundColor: MaterialStateProperty.all(buttonColor),
        shape: MaterialStateProperty.all(
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        ),
        minimumSize: MaterialStateProperty.all(const Size(double.infinity, 56)),
      ),
      child: Text(buttonTitle, style: textStyle),
    );
  }
}
