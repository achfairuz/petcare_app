import 'package:flutter/material.dart';
import 'package:petcare_app/core/constants/app_colors.dart';
import 'package:petcare_app/core/constants/app_texts.dart';

Widget otpInputBoxes(
  BuildContext context,
  List<TextEditingController> controller,
) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: List.generate(4, (index) {
      return SizedBox(
        width: 70,
        height: 90,
        child: TextField(
          controller: controller[index],
          textAlign: TextAlign.center,
          keyboardType: TextInputType.number,
          maxLength: 1,
          style: const TextStyle(fontSize: TextSizes.subTitle),
          decoration: InputDecoration(
            counterText: '',

            border: OutlineInputBorder(
              borderSide: BorderSide(color: AppColors.textSecondary),
              borderRadius: BorderRadius.circular(12),
            ),
            errorBorder: OutlineInputBorder(
              borderSide: BorderSide(color: AppColors.danger),
              borderRadius: BorderRadius.circular(12),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(color: AppColors.primary),
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          onChanged: (value) {
            // pindah ke input berikutnya saat user isi angka
            if (value.isNotEmpty && index < 3) {
              FocusScope.of(context).nextFocus();
            }
          },
        ),
      );
    }),
  );
}
