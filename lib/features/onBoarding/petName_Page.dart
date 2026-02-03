import 'package:flutter/material.dart';
import 'package:petcare_app/core/constants/app_padding.dart';
import 'package:petcare_app/features/widget/button_primary.dart';
import 'package:petcare_app/features/widget/input_widget.dart';

class PetNamePage extends StatefulWidget {
  final String petgender;
  const PetNamePage({super.key, required this.petgender});

  @override
  State<PetNamePage> createState() => _PetNamePageState();
}

class _PetNamePageState extends State<PetNamePage> {
  final TextEditingController _petNameController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: AppPadding.horizontal,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "What is your pet's name?",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 16),
            InputWidget(
              controller: _petNameController,
              label: 'Pet Name',
              isPassword: false,
              icon: Icons.pets,
            ),
            SizedBox(height: 16),
            ButtonPrimary(
              text: 'Next',
              onPressed: () {
                Navigator.pushNamed(context, '/register');
              },
            ),
          ],
        ),
      ),
    );
  }
}
