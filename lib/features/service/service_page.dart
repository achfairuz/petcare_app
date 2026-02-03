import 'package:flutter/material.dart';
import 'package:petcare_app/core/constants/app_colors.dart';
import 'package:petcare_app/core/constants/app_padding.dart';
import 'package:petcare_app/core/constants/app_texts.dart';
import 'package:petcare_app/features/widget/button_icon.dart';
import 'package:petcare_app/features/widget/button_primary.dart';
import 'package:petcare_app/features/widget/search_field_custom.dart';

class ServicePage extends StatefulWidget {
  const ServicePage({super.key});

  @override
  State<ServicePage> createState() => _ServicePageState();
}

class _ServicePageState extends State<ServicePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: AppPadding.vertical,
            child: Column(
              children: [
                Padding(
                  padding: AppPadding.screen,
                  child: Column(
                    children: [
                      _header('Perum ngawi selatan, Ngawi City'),
                      SizedBox(height: 20),
                      _titlePage('Our Services'),
                      SizedBox(height: 20),
                      searchCustomField(
                        boxBorderColor: AppColors.textSecondary.withOpacity(
                          0.4,
                        ),
                      ),
                      SizedBox(height: 20),
                      _promotion(),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

Widget _header(String location) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Row(
        children: [
          Icon(
            Icons.location_on_outlined,
            color: AppColors.primary,
            size: TextSizes.button,
          ),
          SizedBox(width: 4),
          Text(
            location,
            style: TextStyle(
              color: AppColors.primary,
              fontSize: TextSizes.bodySmall,
            ),
          ),
        ],
      ),
      Icon(
        Icons.arrow_forward_ios,
        color: AppColors.primary,
        size: TextSizes.bodySmall,
      ),
    ],
  );
}

Widget _titlePage(String title) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    crossAxisAlignment: CrossAxisAlignment.center,
    children: [
      Text(
        title,
        style: TextStyle(
          fontSize: TextSizes.title,
          fontWeight: FontWeight.bold,
        ),
      ),

      iconButtonSecondary(Icons.settings, () {}),
    ],
  );
}

Widget _promotion() {
  return Container(
    width: double.infinity,

    decoration: BoxDecoration(
      color: AppColors.white,
      borderRadius: BorderRadius.circular(12),
      boxShadow: [
        BoxShadow(
          color: AppColors.black.withOpacity(0.4),
          blurRadius: 6,
          offset: const Offset(0, 3),
        ),
      ],
    ),
    child: Row(
      children: [
        ClipRRect(
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(30),
            bottomLeft: Radius.circular(30),
          ),
          child: Image.asset(
            'assets/grooming/cat_grooming.webp',
            width: 130,

            fit: BoxFit.cover,
          ),
        ),
        const SizedBox(width: 8),
        // 🔧 Tambahkan Expanded agar lebar kolom dibatasi
        Expanded(
          child: Padding(
            padding: AppPadding.medium,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Cashback Untuk Setiap Pembelian Paket Grooming Berlaku Di Bulan November",
                  style: TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: TextSizes.body,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                // Tombol tidak lagi menyebabkan infinite width
                Align(
                  alignment: Alignment.bottomLeft,
                  child: ButtonPrimary(
                    text: "Ambil Sekarang",
                    fontSize: TextSizes.bodySmall,
                    width: 160,
                    height: 40,
                    padding: AppPadding.small,
                    textColor: AppColors.white,
                    backgroundColor: AppColors.primary,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    ),
  );
}
