import 'package:flutter/material.dart';
import 'package:petcare_app/core/constants/app_padding.dart';
import 'package:petcare_app/core/constants/app_texts.dart';
import 'package:petcare_app/features/widget/button_primary.dart';

class GenderPage extends StatefulWidget {
  const GenderPage({super.key});

  @override
  State<GenderPage> createState() => _GenderPageState();
}

class _GenderPageState extends State<GenderPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: AppPadding.horizontal,
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("What is your pet's gender?", style: AppTextStyles.title),
              SizedBox(height: 16),
              Column(
                children: [
                  ButtonPrimary(
                    text: 'Female',
                    icon: Icons.female,
                    fontSize: TextSizes.button,
                    onPressed: () {
                      Navigator.pushNamed(
                        context,
                        '/petName',
                        arguments: {"petGender": 'male'},
                      );
                    },
                  ),
                  SizedBox(height: 16),
                  ButtonPrimary(
                    onPressed: () {
                      Navigator.pushNamed(
                        context,
                        '/petName',
                        arguments: {"petGender": 'male'},
                      );
                    },
                    text: 'Male',
                    fontSize: TextSizes.button,
                    icon: Icons.male,
                    secondaryBtn: true,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
