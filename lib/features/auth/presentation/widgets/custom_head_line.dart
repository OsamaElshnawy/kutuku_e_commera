import 'package:flutter/material.dart';

class CustomHeadLine extends StatelessWidget {
  const CustomHeadLine({
    super.key,
    required this.headLine,
    this.style,
    this.alignment = Alignment.centerLeft,
  });
  final String headLine;
  final TextStyle? style;
  final AlignmentGeometry alignment;
  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: alignment,
      child: Text(
        headLine,
        style: style ?? Theme.of(context).textTheme.headlineMedium,
      ),
    );
  }
}
