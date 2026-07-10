import 'package:flutter/material.dart';
import 'package:imc_calculator/core/app_colors.dart';

class ButtonStyles {
  static final finalButtonStyle = ButtonStyle(
    shape: WidgetStateProperty.all(
      RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(8)),
    ),
    backgroundColor: WidgetStateProperty.all(AppColors.backgroundComponent),
  );
}
