import 'package:flutter/material.dart';

class CustomHeadLine extends StatelessWidget {
  const CustomHeadLine({
    super.key,
    required this.headLine,
    this.style,
    this.alignment = Alignment.centerLeft,
    this.textAlign,
  });

  final String headLine;
  final TextStyle? style;
  final AlignmentGeometry alignment;
  final TextAlign? textAlign;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: alignment,
      child: Text(
        headLine,
        textAlign: textAlign,
        style: style ?? Theme.of(context).textTheme.headlineMedium,
      ),
    );
  }
}