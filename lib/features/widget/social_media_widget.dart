import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:petcare_app/core/constants/app_colors.dart';

Widget SocialMediaButton(IconData icon, Color color, VoidCallback onPressed) {
  return Container(
    width: 60,
    height: 60,
    decoration: BoxDecoration(
      border: Border.all(color: AppColors.textSecondary),
      borderRadius: BorderRadius.circular(8),
    ),
    child: IconButton(
      onPressed: onPressed,
      icon: FaIcon(icon, color: color, size: 28),
    ),
  );
}
