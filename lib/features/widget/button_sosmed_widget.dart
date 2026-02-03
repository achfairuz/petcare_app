import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

Widget buttonSosmedWidget(IconData icon, Color color, VoidCallback onPressed) {
  return Container(
    width: 42,
    height: 42,
    decoration: BoxDecoration(
      color: color.withOpacity(0.1),
      shape: BoxShape.circle,
      border: Border.all(color: color, width: 1.5),
    ),
    child: Center(
      child: IconButton(
        padding: EdgeInsets.zero,
        onPressed: onPressed,
        icon: FaIcon(icon, color: color, size: 18),
        splashRadius: 22,
      ),
    ),
  );
}
