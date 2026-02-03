import 'package:flutter/material.dart';
import 'package:petcare_app/core/constants/app_colors.dart';

Widget iconButtonCustom(IconData icon, VoidCallback onPressed) {
  return Container(
    width: 48,
    height: 48,
    decoration: BoxDecoration(
      color: AppColors.white,
      shape: BoxShape.circle,
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.1),
          blurRadius: 10,
          offset: const Offset(0, 4),
        ),
      ],
    ),
    child: IconButton(
      onPressed: onPressed,
      icon: Icon(icon, size: 28, color: AppColors.textPrimary),
    ),
  );
}

Widget iconButtonPrimary(
  IconData icon,
  VoidCallback onPressed, {
  Color color = AppColors.primary,
  Color textColor = AppColors.white,
}) {
  return Container(
    width: 60,
    height: 60,

    decoration: BoxDecoration(
      color: color,
      borderRadius: BorderRadius.circular(8),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.1),
          blurRadius: 10,
          offset: const Offset(0, 4),
        ),
      ],
    ),
    child: IconButton(
      onPressed: onPressed,
      icon: Icon(icon, size: 36, color: textColor),
    ),
  );
}

Widget iconButtonSecondary(
  IconData icon,
  VoidCallback onPressed, {
  Color color = AppColors.white,
  Color textColor = AppColors.black,
}) {
  return Container(
    width: 52,
    height: 52,

    decoration: BoxDecoration(
      color: color,
      borderRadius: BorderRadius.circular(100),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.1),
          blurRadius: 10,
          offset: const Offset(0, 4),
        ),
      ],
    ),
    child: IconButton(
      onPressed: onPressed,
      icon: Icon(icon, size: 32, color: textColor),
    ),
  );
}
