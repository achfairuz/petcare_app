import 'package:flutter/material.dart';
import 'package:petcare_app/core/constants/app_padding.dart';
import 'package:petcare_app/core/constants/constant.dart';

class InputWidget extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final String? hintText;
  final IconData? icon;
  final bool isPassword;
  const InputWidget({
    super.key,
    required this.controller,
    required this.label,
    this.hintText,
    this.icon,
    required this.isPassword,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      decoration: InputDecoration(
        prefixIcon: Icon(icon, color: Colors.black87),
        labelText: label,
        labelStyle: AppTextStyles.bodySmall,
        hintText: hintText,
        hintStyle: AppTextStyles.body,
        filled: true,
        fillColor: AppColors.white,
        contentPadding: AppPadding.input,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(
            color: AppColors.textSecondary,
            width: 1,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(
            color: AppColors.textSecondary,
            width: 1,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(
            color: AppColors.textSecondary,
            width: 1,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppColors.danger, width: 1),
        ),
      ),
      style: AppTextStyles.body,
    );
  }
}
