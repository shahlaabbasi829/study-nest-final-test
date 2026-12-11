
import 'package:flutter/material.dart';
import 'authcontroller.dart';

class LoginController extends ChangeNotifier {
  bool isLoading = false;
  String? errorMessage;

  Future<bool> login(String email, String password) async {
    errorMessage = null;

    if (email.trim().isEmpty || password.isEmpty) {
      errorMessage = 'Please fill all fields';
      notifyListeners();
      return false;
    }

    if (!email.contains('@') || !email.contains('.')) {
      errorMessage = 'Please enter a valid email';
      notifyListeners();
      return false;
    }

    isLoading = true;
    notifyListeners();

    await Future.delayed(const Duration(seconds: 1));

    isLoading = false;

    bool result = AuthController.login(
      email.trim(),
      password,
    );

    if (!result) {
      errorMessage = 'Invalid email or password';
    }

    notifyListeners();

    return result;
  }
}
