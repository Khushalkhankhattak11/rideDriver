import 'package:flutter/material.dart';

import '../core/constants/app_colors.dart';

class LabelCaps extends StatelessWidget {
  const LabelCaps(
    this.text, {
    this.color = AppColors.onSurfaceVariant,
    super.key,
  });

  final String text;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Text(
      text.toUpperCase(),
      style: TextStyle(
        color: color,
        fontSize: 12,
        height: 1.35,
        fontWeight: FontWeight.w700,
        letterSpacing: 0.6,
      ),
    );
  }
}
