
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'login.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(seconds: 3), () {
      Get.off(() => const LoginScreen());
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5EFE6),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Logo 
            Image.asset(
              'assets/svg/booknest_logo.png',
              height: 120,
              width: 120,
              fit: BoxFit.contain,
            ),
            const SizedBox(height: 15),
            // RichText
             RichText(
              text: TextSpan(
                children: [
                  TextSpan(
                    text: 'Book',
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF795548),
                    ),
                  ),

                  TextSpan(
                    text: 'Nest',
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFFD49A55),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Discover Your Next Read',
              style: TextStyle(
                fontSize: 16,
                color: Colors.brown,
              ),
            ),

            const SizedBox(height: 30),
            const CircularProgressIndicator(
              color: Color(0xFF795548),
            ),
          ],
        ),
      ),
    );
  }
}
