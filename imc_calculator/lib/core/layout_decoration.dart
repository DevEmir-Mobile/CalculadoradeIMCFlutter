import 'package:flutter/material.dart';
import 'package:imc_calculator/core/app_colors.dart';

class LayoutDecoration {
  static BoxDecoration decoration =  BoxDecoration(
          color: AppColors.backgroundComponent,
          borderRadius: BorderRadius.circular(16),
        );
  static var button = ButtonStyle(
              shape: WidgetStatePropertyAll(RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16)
              )),
              backgroundColor: const WidgetStatePropertyAll(AppColors.primary)
            );
}
