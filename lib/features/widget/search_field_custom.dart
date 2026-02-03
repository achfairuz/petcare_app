import 'package:flutter/material.dart';
import 'package:petcare_app/core/constants/app_colors.dart';
import 'package:petcare_app/core/constants/app_texts.dart';

Widget searchCustomField({
  String hintText = "Search",
  Color boxBorderColor = AppColors.primary,
}) {
  return Container(
    height: 60,
    padding: EdgeInsets.symmetric(horizontal: 8),
    decoration: BoxDecoration(
      color: AppColors.white,
      border: Border.all(color: boxBorderColor, width: 1.5),
      borderRadius: BorderRadius.circular(60),
      boxShadow: [
        BoxShadow(
          color: AppColors.black.withOpacity(0.4),
          blurRadius: 6,
          offset: const Offset(0, 3),
        ),
      ],
    ),
    child: TextField(
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: TextStyle(
          color: AppColors.textSecondary,
          fontSize: TextSizes.bodySmall,
        ),
        prefixIcon: Icon(
          Icons.search,
          color: AppColors.textSecondary,
          size: 28,
        ),
        border: InputBorder.none,
        contentPadding: EdgeInsets.symmetric(vertical: 16),
      ),
    ),
  );
}
