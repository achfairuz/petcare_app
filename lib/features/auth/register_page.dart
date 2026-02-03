import 'package:flutter/material.dart';
import 'package:petcare_app/core/constants/app_padding.dart';
import 'package:petcare_app/core/constants/constant.dart';
import 'package:petcare_app/features/widget/button_primary.dart';
import 'package:petcare_app/features/widget/input_widget.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:petcare_app/features/widget/social_media_widget.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _phoneNumberController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();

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
                  'Create New Account',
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
                      controller: _nameController,
                      label: 'Nama lengkap',
                      isPassword: false,
                      icon: Icons.perm_identity,
                    ),
                    SizedBox(height: 12),
                    InputWidget(
                      controller: _usernameController,
                      label: 'Username',
                      isPassword: false,
                      icon: Icons.person,
                    ),
                    SizedBox(height: 12),
                    InputWidget(
                      controller: _emailController,
                      label: 'Email',
                      isPassword: false,
                      icon: Icons.email,
                    ),
                    SizedBox(height: 12),
                    InputWidget(
                      controller: _phoneNumberController,
                      label: 'No Telepon',
                      isPassword: false,
                      icon: Icons.phone,
                    ),
                    SizedBox(height: 12),
                    InputWidget(
                      controller: _passwordController,
                      label: 'Password',
                      isPassword: true,
                      icon: Icons.password,
                    ),
                    SizedBox(height: 12),
                    InputWidget(
                      controller: _passwordController,
                      label: 'Verifikasi password',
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
                  text: 'Register',
                  onPressed: () {
                    Navigator.pushNamed(
                      context,
                      '/verify-email',
                      arguments: {"email": "fairf717@gmail.com"},
                    );
                  },
                ),
                SizedBox(height: 28),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Do you have an account?',
                      style: AppTextStyles.bodySmall,
                    ),
                    SizedBox(width: 8),
                    InkWell(
                      onTap: () {
                        Navigator.pushNamed(context, '/login');
                      },
                      child: Text(
                        'Login',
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
