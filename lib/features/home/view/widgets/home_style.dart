import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';

BoxDecoration cardDecoration() {
  return BoxDecoration(
    color: AppColors.surfaceLowest,
    borderRadius: BorderRadius.circular(12),
    border: Border.all(color: AppColors.surfaceContainer),
    boxShadow: const [
      BoxShadow(
        color: AppColors.shadowLight,
        blurRadius: 10,
        offset: Offset(0, 4),
      ),
    ],
  );
}
