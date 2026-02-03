import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:petcare_app/core/constants/app_colors.dart';
import 'package:petcare_app/core/constants/app_padding.dart';
import 'package:petcare_app/core/constants/app_texts.dart';
import 'package:petcare_app/features/widget/button_custom_widget.dart';
import 'package:petcare_app/features/widget/button_icon.dart';
import 'package:petcare_app/features/widget/button_sosmed_widget.dart';
import 'package:petcare_app/features/widget/card_community_widget.dart';
import 'package:petcare_app/features/widget/card_petcare_widget.dart';
import 'package:petcare_app/features/widget/card_product_widget.dart';
import 'package:petcare_app/features/widget/header_features_.dart';
import 'package:petcare_app/features/widget/search_field_custom.dart';
import 'package:petcare_app/features/widget/service_card_widget.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              _header('assets/profile/avatar.jpg', "Achmad Fairuz"),
              SizedBox(height: 40),
              _search(),
              SizedBox(height: 40),
              _posterWidget(
                "Join Our Animal Lovers Community",
                "Join Now",
                () {},
              ),
              SizedBox(height: 20),
              _services(),
              SizedBox(height: 20),
              _petCareNearbyYou(),
              SizedBox(height: 20),
              _product(),
              SizedBox(height: 20),
              _community(),
              SizedBox(height: 32),
              _sosmed(),
              SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }
}

Widget _header(String image, String name) {
  String lastname = name.split(" ").last;
  return Padding(
    padding: const EdgeInsets.only(right: 20, left: 20, top: 24),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 32,
              backgroundImage: AssetImage(image),
              backgroundColor: Colors.transparent,
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Hello, $lastname",
                  style: TextStyle(
                    fontSize: TextSizes.body,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                ),
                Text(
                  "Good Morning",
                  style: TextStyle(
                    fontSize: TextSizes.bodySmall,
                    color: AppColors.textSecondary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ],
        ),
        iconButtonCustom(Icons.notifications_outlined, () {}),
      ],
    ),
  );
}

Widget _search() {
  return Padding(
    padding: AppPadding.horizontal,
    child: Row(
      children: [
        Expanded(child: searchCustomField()),
        SizedBox(width: 12),
        iconButtonPrimary(Icons.filter_list, () {}),
      ],
    ),
  );
}

Widget _posterWidget(String textTitle, String btnName, VoidCallback onPressed) {
  return Padding(
    padding: AppPadding.horizontal,
    child: Container(
      width: double.infinity,

      decoration: BoxDecoration(
        color: AppColors.secondary,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.15),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 28),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // 🐾 Bagian kiri: teks + tombol
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: 200,
                child: Text(
                  textTitle,
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                    height: 1.3,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              buttonWidgetCustom(
                btnName,
                onPressed,
                8,
                isOutlined: true,
                bgColor: AppColors.white,
                textColor: AppColors.textPrimary,
                textSize: 14,
                borderColor: AppColors.textPrimary,
              ),
            ],
          ),

          // 🐱 Bagian kanan: gambar
          Image.asset('assets/icons/cat.png', height: 72, fit: BoxFit.contain),
        ],
      ),
    ),
  );
}

Widget _services() {
  return Container(
    decoration: BoxDecoration(color: AppColors.white),
    padding: AppPadding.screen,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 🔹 Header
        headerFeaturesWidget("Services", () {}),
        const SizedBox(height: 16),

        // 🔹 Row utama
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- Kolom kiri (Daycare besar + Health kecil)
            Expanded(
              child: Column(
                children: [
                  serviceCard(
                    title: "Daycare",
                    icon: Icons.home,
                    color: Colors.orange.shade100,
                    iconColor: Colors.orange,
                    height: 180, // besar
                    width: 180,
                    isRow: false,
                  ),
                  const SizedBox(height: 12),
                  serviceCard(
                    title: "Health",
                    icon: Icons.health_and_safety,
                    color: Colors.green.shade100,
                    iconColor: Colors.green,
                    height: 85, // kecil
                    width: 180,
                    isRow: true,
                  ),
                ],
              ),
            ),

            const SizedBox(width: 4),

            // --- Kolom kanan (Tracking kecil + Grooming besar)
            Expanded(
              child: Column(
                children: [
                  serviceCard(
                    title: "Tracking",
                    icon: Icons.location_on,
                    color: Colors.pink.shade100,
                    iconColor: Colors.pink,
                    height: 85,
                    isRow: true,
                  ),
                  const SizedBox(height: 12),
                  serviceCard(
                    title: "Grooming",
                    icon: Icons.pets,
                    color: Colors.purple.shade100,
                    iconColor: Colors.purple,
                    isRow: false,
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    ),
  );
}

Widget _petCareNearbyYou() {
  return Container(
    width: double.infinity,
    color: AppColors.white,
    padding: AppPadding.screen,
    child: Column(
      children: [
        headerFeaturesWidget("Pet Care Nearby You", () {}),
        SizedBox(height: 16),
        ListView.builder(
          itemCount: 3, // jumlah item yang mau ditampilkan
          shrinkWrap: true, // biar bisa dipakai di dalam Column
          physics:
              const NeverScrollableScrollPhysics(), // nonaktifkan scroll kalau di dalam SingleChildScrollView
          itemBuilder: (context, index) {
            return PetCareCard(
              name: "Widodo Pet Care",
              distance: "4.5 km",
              reviews: "120",
              onPressed: () {
                // aksi tombol
              },
            );
          },
        ),
      ],
    ),
  );
}

Widget _product() {
  return Container(
    width: double.infinity,
    color: AppColors.white,
    padding: AppPadding.screen,
    child: ListView(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      children: [
        headerFeaturesWidget("Products", () {}),
        const SizedBox(height: 20),

        // ✅ GridView di dalam ListView (harus shrinkWrap)
        GridView.count(
          crossAxisCount: 2,
          mainAxisSpacing: 8,
          crossAxisSpacing: 8,
          childAspectRatio: 0.74,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          children: const [
            CardProduct(
              title: "ABC",
              image: 'assets/grooming/cat_grooming.webp',
              price: 12000,
              sold: 12,
              rate: 4.5,
              location: "Kota Jakarta",
              discount: 40,
            ),
            CardProduct(
              title: "XYZ",
              image: 'assets/grooming/cat_grooming.webp',
              price: 18000,
              sold: 9,
              rate: 4.7,
              location: "Kota Bandung",
              discount: 20,
            ),
            CardProduct(
              title: "Meow Mart",
              image: 'assets/grooming/cat_grooming.webp',
              price: 25000,
              sold: 21,
              rate: 4.9,
              location: "Kota Surabaya",
              discount: 15,
            ),
          ],
        ),
      ],
    ),
  );
}

Widget _community() {
  return Container(
    width: double.infinity,
    padding: AppPadding.screen,
    decoration: BoxDecoration(color: AppColors.white),
    child: Column(
      children: [
        headerFeaturesWidget("Find Your Community", () {}),
        SizedBox(height: 20),
        SizedBox(
          height: 216,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: 5,
            separatorBuilder: (context, index) => const SizedBox(width: 12),
            itemBuilder: (context, index) {
              return cardCommunity(
                "Malang Animal",
                "/assets/grooming/cat_grooming.webp",
                () {},
              );
            },
          ),
        ),
      ],
    ),
  );
}

Widget _sosmed() {
  return Padding(
    padding: AppPadding.vertical,
    child: Column(
      children: [
        Text(
          "PT. Petzy Indonesia",
          style: TextStyle(
            color: AppColors.primary,
            fontSize: TextSizes.body,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            buttonSosmedWidget(FontAwesomeIcons.facebookF, Colors.blue, () {
              // aksi facebook
            }),
            const SizedBox(width: 12),
            buttonSosmedWidget(FontAwesomeIcons.instagram, Colors.purple, () {
              // aksi instagram
            }),
            const SizedBox(width: 12),
            buttonSosmedWidget(FontAwesomeIcons.xTwitter, Colors.black, () {
              // aksi twitter / X
            }),
            const SizedBox(width: 12),
            buttonSosmedWidget(FontAwesomeIcons.whatsapp, Colors.green, () {
              // aksi whatsapp
            }),
          ],
        ),
      ],
    ),
  );
}
