import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:petcare_app/core/constants/app_colors.dart';
import 'package:petcare_app/core/constants/app_padding.dart';
import 'package:petcare_app/core/constants/app_texts.dart';
import 'package:petcare_app/features/widget/button_primary.dart';
import 'package:petcare_app/features/widget/input_widget.dart';
import 'package:petcare_app/features/widget/social_media_widget.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          // ⬅️ Pusatkan seluruh isi
          child: SingleChildScrollView(
            // ⬅️ Agar tetap bisa di-scroll kalau layar kecil
            padding: AppPadding.screen,
            child: Column(
              mainAxisAlignment:
                  MainAxisAlignment.start, // ⬅️ Biar tetap rapi di tengah
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Hello 👋,",
                  style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
                ),
                Text(
                  "Welcome Back!",
                  style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                Text(
                  "Water is life. Water is a basic human need. In various lines of life, humans need water.",
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: AppColors.textSecondary,
                  ),
                ),
                SizedBox(height: 32),
                Column(
                  children: [
                    InputWidget(
                      controller: _usernameController,
                      label: 'Username',
                      isPassword: false,
                      icon: Icons.person,
                    ),
                    SizedBox(height: 12),

                    InputWidget(
                      controller: _passwordController,
                      label: 'Password',
                      isPassword: true,
                      icon: Icons.password,
                    ),

                    SizedBox(height: 40),
                  ],
                ),
                Row(
                  children: [
                    const Expanded(
                      child: Divider(
                        color: Colors.grey,
                        thickness: 1,
                        endIndent: 10,
                      ),
                    ),
                    Text("Or", style: TextStyle(color: Colors.grey[600])),
                    const Expanded(
                      child: Divider(
                        color: Colors.grey,
                        thickness: 1,
                        indent: 10,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 18),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SocialMediaButton(
                      FontAwesomeIcons.google,
                      Colors.red,
                      () {},
                    ),
                    const SizedBox(width: 15),
                    SocialMediaButton(
                      FontAwesomeIcons.apple,
                      Colors.black,
                      () {},
                    ),
                    const SizedBox(width: 15),
                    SocialMediaButton(
                      FontAwesomeIcons.facebookF,
                      Colors.blue,
                      () {},
                    ),
                  ],
                ),
                SizedBox(height: 48),
                ButtonPrimary(
                  text: 'Login',
                  onPressed: () {
                    Navigator.pushReplacementNamed(context, '/home');
                  },
                ),
                SizedBox(height: 28),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Don't you have an account?",
                      style: AppTextStyles.bodySmall,
                    ),
                    SizedBox(width: 8),
                    InkWell(
                      onTap: () {
                        Navigator.pushNamed(context, '/register');
                      },
                      child: Text(
                        'Register',
                        style: TextStyle(color: AppColors.primary),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
