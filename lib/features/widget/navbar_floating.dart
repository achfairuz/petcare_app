import 'package:flutter/material.dart';
import 'package:petcare_app/features/home/home_page.dart';
import 'package:petcare_app/features/service/service_page.dart';

class CustomFloatingNavBar extends StatefulWidget {
  const CustomFloatingNavBar({super.key});

  @override
  State<CustomFloatingNavBar> createState() => _CustomFloatingNavBarState();
}

class _CustomFloatingNavBarState extends State<CustomFloatingNavBar> {
  int selectedIndex = 0;

  // Daftar halaman
  final List<Widget> pages = [const HomePage(), const ServicePage()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      backgroundColor: Colors.grey[100],

      // Ganti isi halaman berdasarkan selectedIndex
      body: pages[selectedIndex],

      bottomNavigationBar: Padding(
        padding: const EdgeInsets.only(bottom: 16, left: 16, right: 16),
        child: Container(
          height: 70,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(50),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _navButton(Icons.home_rounded, 0),
              _navButton(Icons.medical_services_rounded, 1),
              _centerButton(Icons.shopping_bag_rounded, 2),
              _navButton(Icons.chat_bubble_outline_rounded, 3),
              GestureDetector(
                onTap: () => setState(() => selectedIndex = 4),
                child: const CircleAvatar(
                  radius: 18,
                  backgroundImage: AssetImage('assets/profile/avatar.jpg'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _navButton(IconData icon, int index) {
    final isActive = selectedIndex == index;
    return IconButton(
      onPressed: () => setState(() => selectedIndex = index),
      icon: Icon(
        icon,
        size: 28,
        color: isActive ? Colors.orange : Colors.grey.withOpacity(0.6),
      ),
    );
  }

  Widget _centerButton(IconData icon, int index) {
    final isActive = selectedIndex == index;
    return GestureDetector(
      onTap: () => setState(() => selectedIndex = index),
      child: Container(
        width: 60,
        height: 60,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
            color: isActive ? Colors.orange : Colors.grey.withOpacity(0.3),
            width: 2,
          ),
        ),
        child: Icon(
          icon,
          size: 28,
          color: isActive ? Colors.orange : Colors.grey.withOpacity(0.6),
        ),
      ),
    );
  }
}
