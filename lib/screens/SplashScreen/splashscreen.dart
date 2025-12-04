import 'dart:async';
import 'package:eventup/screens/AuthScreen/getstaredscreen.dart';
import 'package:eventup/screens/HomeScreen/mainscreen.dart';
import 'package:eventup/screens/MoreScreen/onboardingscreen.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Splashscreen extends StatefulWidget {
  const Splashscreen({super.key});

  @override
  State<Splashscreen> createState() => _SplashscreenState();
}

class _SplashscreenState extends State<Splashscreen> {
  @override
  void initState() {
    super.initState();
    _navigateAfterDelay();
  }

  Future<void> _navigateAfterDelay() async {
    await Future.delayed(const Duration(seconds: 3));

    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('token');
    final hasOnboarded = prefs.getBool('hasOnboarded') ?? false;

    if (token != null) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const MainScreen()),
      );
      return;
    }

    if (hasOnboarded) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const GetStartedScreen()),
      );
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const OnboardingScreen()),
      );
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
