import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppTextStyles {
  static const heading = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.bold,
    color: AppColors.textDark,
  );

  static const title = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.bold,
    color: AppColors.textDark,
  );

  static const body = TextStyle(
    fontSize: 16,
    color: AppColors.textDark,
  );

  static const bodySecondary = TextStyle(
    fontSize: 16,
    color: AppColors.secondary,
  );

  static const caption = TextStyle(
    fontSize: 14,
    color: AppColors.secondary,
  );

  static const button = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.bold,
    color: Colors.white,
  );
}
