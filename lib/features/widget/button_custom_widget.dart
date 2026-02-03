import 'package:flutter/material.dart';
import 'package:petcare_app/core/constants/app_colors.dart';
import 'package:petcare_app/core/constants/app_texts.dart';

Widget buttonWidgetCustom(
  String btnName,
  VoidCallback onPressed,
  double radius, {
  Color bgColor = AppColors.white,
  Color borderColor =
      AppColors.primary, // warna default: oranye atau sesuai tema kamu
  double textSize = TextSizes.button,
  Color textColor = AppColors.textPrimary,
  double horizontalPadding = 20,
  double verticalPadding = 5,
  bool isOutlined = true, // bisa diubah jadi tombol full color
}) {
  return ElevatedButton(
    onPressed: onPressed,
    style: ElevatedButton.styleFrom(
      backgroundColor: isOutlined ? bgColor : borderColor,
      foregroundColor: textColor,
      elevation: 0,
      padding: EdgeInsets.symmetric(
        horizontal: horizontalPadding,
        vertical: verticalPadding,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(radius),
        side: BorderSide(
          color: borderColor,
          width: isOutlined ? 1.5 : 0, // hanya tampil jika outlined
        ),
      ),
    ),
    child: Text(
      btnName,
      style: TextStyle(
        fontSize: textSize,
        fontWeight: FontWeight.w600,
        color: isOutlined ? textColor : Colors.white,
      ),
    ),
  );
}
