import 'dart:async';

import 'package:eventup/screens/AuthScreen/get_started_screen.dart';
import 'package:eventup/screens/HomeScreen/main_screen.dart';
import 'package:eventup/screens/MoreScreen/onboarding_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _navigateAfterDelay();
  }

  Future<void> _navigateAfterDelay() async {
    await Future.delayed(const Duration(seconds: 3));

    if (!mounted) return;
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('token');
    final hasOnboarded = prefs.getBool('hasOnboarded') ?? false;

    if (token != null) {
      Get.offAll(MainScreen());
      return;
    }

    if (hasOnboarded) {
      Get.offAll(GetStartedScreen());
    } else {
      Get.offAll(OnboardingScreen());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      body: const Center(
        child: Text(
          'Eventup',
          style: TextStyle(
            fontSize: 35,
            color: Color.fromARGB(255, 129, 30, 187),
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
