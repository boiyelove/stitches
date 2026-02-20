import 'package:flutter/material.dart';

class AppColors {
  static const background = Color(0xFF111714);
  static const primary = Color(0xFF38E07B);
  static const border = Color(0xFF3D5245);
  static const cardBackground = Color(0xFF1C2620);
  static const secondary = Color(0xFF29382F);
  static const textPrimary = Colors.white;
  static const textSecondary = Color(0xFF9EB7A8);
  static const textHint = Color(0xFF577563);
  static const error = Colors.red;
}

class AppTextStyles {
  static const heading = TextStyle(
    color: AppColors.textPrimary,
    fontSize: 18,
    fontWeight: FontWeight.bold,
  );

  static const title = TextStyle(
    color: AppColors.textPrimary,
    fontSize: 16,
    fontWeight: FontWeight.w500,
  );

  static const body = TextStyle(
    color: AppColors.textPrimary,
    fontSize: 16,
  );

  static const bodySecondary = TextStyle(
    color: AppColors.textSecondary,
    fontSize: 16,
  );

  static const caption = TextStyle(
    color: AppColors.textSecondary,
    fontSize: 14,
  );

  static const hint = TextStyle(
    color: AppColors.textHint,
    fontSize: 16,
  );
}

class AppButtonStyles {
  static final primary = ElevatedButton.styleFrom(
    backgroundColor: AppColors.primary,
    foregroundColor: AppColors.background,
    padding: const EdgeInsets.symmetric(vertical: 16),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(12),
    ),
  );

  static final secondary = ElevatedButton.styleFrom(
    backgroundColor: AppColors.secondary,
    foregroundColor: AppColors.textPrimary,
    padding: const EdgeInsets.symmetric(vertical: 16),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(12),
    ),
  );
}

class AppDecorations {
  static BoxDecoration card = BoxDecoration(
    border: Border.all(color: AppColors.border),
    borderRadius: BorderRadius.circular(12),
    color: AppColors.cardBackground,
  );

  static BoxDecoration cardNoBorder = BoxDecoration(
    borderRadius: BorderRadius.circular(12),
    color: AppColors.cardBackground,
  );

  static InputDecoration textField(String hint) => InputDecoration(
    hintText: hint,
    hintStyle: AppTextStyles.hint,
    filled: true,
    fillColor: AppColors.cardBackground,
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(color: AppColors.border),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(color: AppColors.border),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(color: AppColors.primary),
    ),
  );
}
