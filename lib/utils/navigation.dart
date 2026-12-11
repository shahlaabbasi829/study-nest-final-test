
import 'package:flutter/material.dart';
import '../view/login.dart';
import '../view/signupScreen.dart';
import '../view/HomeScreen.dart';

class AppNavigation {
  static void goToLogin(BuildContext context) {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => const LoginScreen(),
      ),
    );
  }

  static void goToSignup(BuildContext context) {
  Future.delayed(const Duration(seconds: 2), () {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const SignupScreen(),
      ),
    );
  });
}

  static void goToHome(BuildContext context) {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => const Homescreen(),
      ),
    );
  }

  static void goBack(BuildContext context) {
    Navigator.pop(context);
  }
}
