import 'package:flutter/material.dart';
import 'package:petcare_app/core/constants/constant.dart';

class ButtonPrimary extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final Color backgroundColor;
  final Color textColor;
  final double height;
  final double borderRadius;
  final double width;
  final EdgeInsetsGeometry padding;
  final double fontSize;
  final IconData? icon;
  final bool iconRight;
  final bool secondaryBtn;
  const ButtonPrimary({
    super.key,
    required this.text,
    this.onPressed,
    this.backgroundColor = Colors.black,
    this.textColor = Colors.white,
    this.height = 60,
    this.borderRadius = 24,
    this.width = double.infinity,
    this.padding = const EdgeInsets.symmetric(horizontal: 40, vertical: 14),
    this.fontSize = TextSizes.base,
    this.icon,
    this.iconRight = false,
    this.secondaryBtn = false,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: secondaryBtn ? Colors.amberAccent : backgroundColor,
        elevation: secondaryBtn ? 0 : 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(borderRadius),
        ),
        padding: EdgeInsets.zero,
        side: secondaryBtn
            ? const BorderSide(color: Colors.black, width: 1.5)
            : null,
      ),
      onPressed: onPressed,
      child: Container(
        width: width,
        height: height,
        padding: padding,
        decoration: BoxDecoration(
          color: secondaryBtn ? Colors.white : backgroundColor,

          border: secondaryBtn
              ? Border.all(color: Colors.black, width: 1.5)
              : null,
          borderRadius: BorderRadius.circular(borderRadius),
        ),

        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (icon != null && !iconRight) ...[
              Icon(
                icon,
                color: secondaryBtn ? Colors.black87 : textColor,
                size: 32,
              ),
              const SizedBox(width: 8),
            ],
            Text(
              text,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: secondaryBtn ? Colors.black87 : textColor,
                fontSize: fontSize,
                fontWeight: FontWeight.w500,
              ),
            ),

            if (icon != null && iconRight) ...[
              const SizedBox(width: 8),
              Icon(icon, color: textColor, size: fontSize),
            ],
          ],
        ),
      ),
    );
  }
}
