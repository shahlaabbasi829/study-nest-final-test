
import 'package:flutter/material.dart';
import '../controller/logincontroller.dart';
import '../utils/navigation.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final LoginController controller = LoginController();

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  bool hidePassword = true;

  Future<void> loginUser() async {
    bool result = await controller.login(
      emailController.text,
      passwordController.text,
    );

    if (!mounted) return;

    if (result) {
      AppNavigation.goToHome(context);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(controller.errorMessage ?? 'Login failed'),
        ),
      );
    }
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F7FC),
      body: ListView(
        padding: const EdgeInsets.all(25),
        children: [
          const SizedBox(height: 70),
          Center(
            child: Container(
              height: 75,
              width: 75,
              decoration: BoxDecoration(
                color: const Color(0xFF6652C5),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Icon(
                Icons.menu_book_rounded,
                color: Colors.white,
                size: 42,
              ),
            ),
          ),
          const SizedBox(height: 25),
          const Text(
            'Welcome back',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Color(0xFF6652C5),
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Login to continue your reading journey',
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 40),

          const Text('Email'),
          const SizedBox(height: 8),
          TextField(
            controller: emailController,
            keyboardType: TextInputType.emailAddress,
            decoration: const InputDecoration(
              hintText: 'Enter your email',
              border: OutlineInputBorder(),
            ),
          ),

          const SizedBox(height: 20),
          const Text('Password'),
          const SizedBox(height: 8),
          TextField(
            controller: passwordController,
            obscureText: hidePassword,
            decoration: InputDecoration(
              hintText: 'Enter your password',
              border: const OutlineInputBorder(),
              suffixIcon: IconButton(
                onPressed: () {
                  setState(() {
                    hidePassword = !hidePassword;
                  });
                },
                icon: Icon(
                  hidePassword
                      ? Icons.visibility_off
                      : Icons.visibility,
                ),
              ),
            ),
          ),

          const SizedBox(height: 28),
          AnimatedBuilder(
            animation: controller,
            builder: (context, child) {
              return SizedBox(
                height: 52,
                child: ElevatedButton(
                  onPressed: controller.isLoading ? null : loginUser,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF6652C5),
                    foregroundColor: Colors.white,
                  ),
                  child: controller.isLoading
                      ? const CircularProgressIndicator(
                          color: Colors.white,
                        )
                      : const Text('Login'),
                ),
              );
            },
          ),

          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text("Don't have an account?"),
              TextButton(
                onPressed: () => AppNavigation.goToSignup(context),
                child: const Text(
                  'Sign Up',
                  style: TextStyle(
                    color: Color(0xFF6652C5),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
