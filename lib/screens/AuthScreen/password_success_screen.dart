import 'package:flutter/material.dart';

class Changepasswordsuccessscreen extends StatefulWidget {
  const Changepasswordsuccessscreen({super.key});

  @override
  State<Changepasswordsuccessscreen> createState() =>
      _ChangepasswordsuccessscreenState();
}

class _ChangepasswordsuccessscreenState
    extends State<Changepasswordsuccessscreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(backgroundColor: Colors.white),
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'You have Successfully \nChanged your password',
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  fontSize: 22,
                ),
              ),

              const SizedBox(height: 40),
              ElevatedButton(
                onPressed: () {
                  Navigator.pushNamedAndRemoveUntil(
                    context,
                    '/login',
                    (route) => false,
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF6656C0),
                  minimumSize: Size.fromHeight(55),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadiusGeometry.circular(11),
                  ),
                ),
                child: Text('Login', style: TextStyle(color: Colors.white)),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
