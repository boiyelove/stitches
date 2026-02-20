import 'package:flutter/material.dart';
import '../config/app_theme.dart';

class AppTextField extends StatelessWidget {
  final String hint;
  final TextEditingController controller;
  final int? maxLines;
  final TextInputType? keyboardType;

  const AppTextField({
    super.key,
    required this.hint,
    required this.controller,
    this.maxLines = 1,
    this.keyboardType,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      maxLines: maxLines,
      keyboardType: keyboardType,
      style: AppTextStyles.body,
      decoration: AppDecorations.textField(hint),
    );
  }
}
