import 'package:flutter/material.dart';
import 'package:petcare_app/core/constants/app_colors.dart';
import 'package:petcare_app/core/constants/app_texts.dart';

Widget headerFeaturesWidget(String textFeatures, VoidCallback onTap) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    crossAxisAlignment: CrossAxisAlignment.end,
    children: [
      Text(
        textFeatures,
        style: TextStyle(
          fontSize: TextSizes.button,
          fontWeight: FontWeight.w600,
          color: AppColors.textPrimary,
        ),
      ),
      InkWell(
        onTap: onTap,
        child: Row(
          children: [
            Text(
              'See all',
              style: TextStyle(
                decoration: TextDecoration.underline,
                decorationThickness: 1,
                decorationColor: AppColors.primary,
                fontSize: TextSizes.bodySmall,
                color: AppColors.primary,
              ),
            ),

            Icon(Icons.keyboard_arrow_right_outlined, color: AppColors.primary),
          ],
        ),
      ),
    ],
  );
}
