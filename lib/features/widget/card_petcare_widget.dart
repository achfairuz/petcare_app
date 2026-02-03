import 'package:flutter/material.dart';
import 'package:petcare_app/core/constants/app_colors.dart';
import 'package:petcare_app/core/constants/app_texts.dart';
import 'package:petcare_app/features/widget/button_custom_widget.dart';
import 'package:petcare_app/features/widget/button_primary.dart';

class PetCareCard extends StatelessWidget {
  final String name;
  final String distance;
  final String reviews;
  final VoidCallback onPressed;

  const PetCareCard({
    super.key,
    required this.name,
    required this.distance,
    required this.reviews,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 180,
      margin: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: AppColors.black.withOpacity(0.1)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 12,
            spreadRadius: 2,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        children: [
          // 🐱 Gambar di kiri
          ClipRRect(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(30),
              bottomLeft: Radius.circular(30),
            ),
            child: Image.asset(
              'assets/grooming/cat_grooming.webp',
              width: 120,
              height: double.infinity,
              fit: BoxFit.cover,
            ),
          ),

          // 📄 Konten di kanan
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Judul
                  Text(
                    name,
                    style: const TextStyle(
                      fontSize: TextSizes.body,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 8),

                  // Info jarak & review
                  Row(
                    children: [
                      _infoIcon(
                        icon: Icons.location_on_outlined,
                        text: "$distance KM",
                        color: Colors.redAccent,
                      ),
                      const SizedBox(width: 12),
                      _infoIcon(
                        icon: Icons.star_border,
                        text: "$reviews Reviews",
                        color: Colors.redAccent,
                      ),
                    ],
                  ),
                  const Spacer(),

                  // Tombol
                  buttonWidgetCustom(
                    "View Location",
                    onPressed,
                    14,
                    bgColor: AppColors.primary,
                    textSize: TextSizes.body,
                    textColor: AppColors.white,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _infoIcon({
    required IconData icon,
    required String text,
    required Color color,
  }) {
    return Row(
      children: [
        Icon(icon, color: color, size: 22),
        const SizedBox(width: 4),
        Text(
          text,
          style: TextStyle(
            color: color,
            fontWeight: FontWeight.w600,
            fontSize: 12,
          ),
        ),
      ],
    );
  }
}
