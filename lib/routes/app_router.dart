import 'package:flutter/material.dart';
import 'package:petcare_app/features/auth/login_page.dart';
import 'package:petcare_app/features/auth/register_page.dart';
import 'package:petcare_app/features/auth/verified_email.dart';
import 'package:petcare_app/features/home/home_page.dart';
import 'package:petcare_app/features/onBoarding/gender_page.dart';
import 'package:petcare_app/features/onBoarding/onBoarding.dart';
import 'package:petcare_app/features/onBoarding/petName_Page.dart';
import 'package:petcare_app/features/widget/navbar_floating.dart';

class AppRouter {
  static const String home = '/home';
  static const String services = '/services';
  static const String login = '/login';
  static const String register = '/register';
  static const String onBoarding = '/onBoarding';
  static const String gender = '/gender';
  static const String petName = '/petName';
  static const String verifyEmail = '/verify-email';

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case onBoarding:
        return MaterialPageRoute(builder: (_) => OnboardingPetApp());
      case gender:
        return MaterialPageRoute(builder: (_) => GenderPage());
      case petName:
        final args = settings.arguments as Map<String, dynamic>;
        return MaterialPageRoute(
          builder: (_) => PetNamePage(petgender: args['petGender']),
        );
      case register:
        return MaterialPageRoute(builder: (_) => RegisterPage());
      case login:
        return MaterialPageRoute(builder: (_) => LoginPage());
      case verifyEmail:
        final args = settings.arguments as Map<String, dynamic>;
        return MaterialPageRoute(
          builder: (context) => VerifiedEmailPage(email: args['email']),
        );
      case home:
        return MaterialPageRoute(
          builder: (context) => const CustomFloatingNavBar(),
        );
      case services:
        return MaterialPageRoute(
          builder: (context) => const CustomFloatingNavBar(),
        );
      // case login:
      //   return MaterialPageRoute(builder: (_) => LoginPage());
      // case register:
      //   return MaterialPageRoute(builder: (_) => RegisterPage());
      default:
        return MaterialPageRoute(
          builder: (_) => Text("No route defined for ${settings.name}"),
        );
    }
  }
}
