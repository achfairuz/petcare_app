import 'package:flutter/material.dart';

/// 🔹 Card model kolom (ikon di atas, teks di bawah)
Widget serviceCard({
  required String title,
  required IconData icon,
  required Color color,
  required Color iconColor,
  required bool isRow,
  double width = 180,
  double height = 180,
}) {
  return Container(
    width: width,
    height: height,
    decoration: BoxDecoration(
      color: color.withOpacity(0.15),
      borderRadius: BorderRadius.circular(20),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.08), // bayangan halus
          blurRadius: 10, // semakin besar, semakin lembut
          spreadRadius: 2, // seberapa jauh penyebaran
          offset: const Offset(0, 4), // arah bayangan ke bawah
        ),
      ],
    ),
    child: isRow
        ? Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 16,
                  color: Colors.black,
                ),
              ),
              const SizedBox(width: 6),
              Icon(icon, size: 50, color: iconColor),
            ],
          )
        : Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 60, color: iconColor),
              const SizedBox(height: 10),
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 16,
                  color: Colors.black,
                ),
              ),
            ],
          ),
  );
}
