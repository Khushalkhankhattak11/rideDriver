import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';

InputDecoration underlineDecoration(String hint) {
  return InputDecoration(
    hintText: hint,
    hintStyle: const TextStyle(color: AppColors.outline),
    contentPadding: const EdgeInsets.symmetric(vertical: 8),
    enabledBorder: const UnderlineInputBorder(
      borderSide: BorderSide(color: AppColors.outlineVariant),
    ),
    focusedBorder: const UnderlineInputBorder(
      borderSide: BorderSide(color: AppColors.secondary, width: 1.5),
    ),
  );
}

BoxDecoration cardDecoration() {
  return BoxDecoration(
    color: AppColors.surfaceLowest,
    borderRadius: BorderRadius.circular(12),
    boxShadow: const [
      BoxShadow(
        color: AppColors.shadowLight,
        blurRadius: 12,
        offset: Offset(0, 4),
      ),
    ],
  );
}
