import 'package:flutter/material.dart';
import 'package:petcare_app/core/constants/app_colors.dart';

class AppTextStyles {
  static const title = TextStyle(fontSize: 32, fontWeight: FontWeight.bold);

  static const subTitle = TextStyle(fontSize: 24, fontWeight: FontWeight.w600);

  static const base = TextStyle(fontSize: 18, fontWeight: FontWeight.w500);

  static const body = TextStyle(fontSize: 16, fontWeight: FontWeight.normal);

  static const bodySmall = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.normal,
    color: AppColors.textSecondary,
  );

  static const caption = TextStyle(fontSize: 12, fontWeight: FontWeight.w300);
}

class TextSizes {
  static const double title = 32;
  static const double subTitle = 24;
  static const double button = 20;
  static const double base = 18;
  static const double body = 16;
  static const double bodySmall = 14;
  static const double caption = 12;
}
