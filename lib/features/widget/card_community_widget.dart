import 'package:flutter/material.dart';
import 'package:petcare_app/core/constants/app_colors.dart';
import 'package:petcare_app/core/constants/constant.dart';
import 'package:petcare_app/features/widget/button_custom_widget.dart';

Widget cardCommunity(String name, String image, VoidCallback onPressed) {
  return Container(
    padding: EdgeInsets.all(16),
    decoration: BoxDecoration(
      border: Border.all(color: AppColors.primary, width: 1.5),
      borderRadius: BorderRadius.circular(20),
    ),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            CircleAvatar(backgroundImage: AssetImage(image), radius: 40),
            SizedBox(height: 8),
            Row(
              children: [
                Text(
                  name,
                  style: TextStyle(
                    fontSize: TextSizes.body,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                ),
                SizedBox(width: 4),
                Icon(Icons.verified, color: Colors.blue),
              ],
            ),
          ],
        ),
        buttonWidgetCustom(
          'Follow',
          onPressed,
          20,
          bgColor: AppColors.primary,
          textColor: AppColors.white,
          textSize: TextSizes.body,
          isOutlined: false,
        ),
      ],
    ),
  );
}
