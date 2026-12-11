
import 'package:flutter/material.dart';
import '../controller/authcontroller.dart';
import '../utils/navigation.dart';

class Homescreen extends StatelessWidget {
  const Homescreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F7FC),
      appBar: AppBar(
        title: const Text('BookNest'),
        backgroundColor: const Color(0xFF6652C5),
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            onPressed: () {
              AppNavigation.goToLogin(context);
            },
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Hello, ${AuthController.userName ?? 'Reader'}!',
              style: const TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
                color: Color(0xFF6652C5),
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              'Discover your next favourite book.',
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 25),
            TextField(
              decoration: InputDecoration(
                hintText: 'Search books...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 30),
            const Text(
              'Discover Books',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 15),
            const Center(
              child: Text('Your books will appear here.'),
            ),
          ],
        ),
      ),
    );
  }
}
