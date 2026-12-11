
import 'package:flutter/material.dart';
import 'authcontroller.dart';

class SignupController extends ChangeNotifier {
  bool isLoading = false;
  String? errorMessage;

  Future<bool> signup(
    String name,
    String email,
    String password,
    String confirmPassword,
  ) async {
    errorMessage = null;

    if (name.trim().isEmpty ||
        email.trim().isEmpty ||
        password.isEmpty ||
        confirmPassword.isEmpty) {
      errorMessage = 'Please fill all fields';
      notifyListeners();
      return false;
    }

    if (!email.contains('@') || !email.contains('.')) {
      errorMessage = 'Please enter a valid email';
      notifyListeners();
      return false;
    }

    if (password.length < 6) {
      errorMessage = 'Password must be at least 6 characters';
      notifyListeners();
      return false;
    }

    if (password != confirmPassword) {
      errorMessage = 'Passwords do not match';
      notifyListeners();
      return false;
    }

    isLoading = true;
    notifyListeners();

    await Future.delayed(const Duration(seconds: 1));

    AuthController.register(
      name.trim(),
      email.trim(),
      password,
    );

    isLoading = false;
    notifyListeners();

    return true;
  }
}
