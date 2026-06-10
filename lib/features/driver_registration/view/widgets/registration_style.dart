import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';

InputDecoration inputDecoration(
  String hint, {
  IconData? prefixIcon,
  String? prefix,
}) {
  return InputDecoration(
    hintText: hint.isEmpty ? null : hint,
    prefixIcon: prefixIcon == null
        ? null
        : Icon(prefixIcon, color: AppColors.outline),
    prefixText: prefix,
    filled: true,
    fillColor: AppColors.surfaceLowest,
    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: const BorderSide(color: AppColors.outlineVariant),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: const BorderSide(color: AppColors.secondary, width: 1.5),
    ),
    border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
  );
}

BoxDecoration cardDecoration() {
  return BoxDecoration(
    color: AppColors.surfaceLowest,
    borderRadius: BorderRadius.circular(12),
    border: Border.all(color: AppColors.outlineVariant),
    boxShadow: const [
      BoxShadow(
        color: AppColors.shadowLight,
        blurRadius: 12,
        offset: Offset(0, 4),
      ),
    ],
  );
}
