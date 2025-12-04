import 'dart:convert';

import 'package:eventup/screens/AuthScreen/changepasswordsuccessscreen.dart';
import 'package:eventup/repository/apiservices.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class Forgetpasswordscreen extends StatefulWidget {
  final String email;
  const Forgetpasswordscreen(this.email, {super.key});

  @override
  State<Forgetpasswordscreen> createState() => _ForgetpasswordscreenState();
}

class _ForgetpasswordscreenState extends State<Forgetpasswordscreen> {
  final _formkey = GlobalKey<FormState>();
  TextEditingController passwordcontroller = TextEditingController();
  TextEditingController confirmpasswordcontroller = TextEditingController();
  // bool _loading = false;
  bool _obscurePassword = true;
  bool _obscureconfirmPassword = true;

  Future<void> forgotpassword() async {
    if (!_formkey.currentState!.validate()) return;

    String apiUrl = Apiservices.changepassword;

    if (passwordcontroller.text.trim() !=
        confirmpasswordcontroller.text.trim()) {
      Get.snackbar(
        'Enter Valid Password',
        'Password and confirm Password should be same',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
      );
    } else {
      try {
        final response = await http.post(
          Uri.parse(apiUrl),
          headers: {"Content-Type": "application/json"},
          body: jsonEncode({
            "email": widget.email,
            "password": passwordcontroller.text.trim(),
          }),
        );

        final data = jsonDecode(response.body);
        if ((response.statusCode == 200 || response.statusCode == 201) &&
            (data['status'] == 'success')) {
          await Future.delayed(const Duration(seconds: 1));
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (context) => const Changepasswordsuccessscreen(),
            ),
          );
        } else {
          final error = jsonDecode(response.body);

          Get.snackbar('Error! Something wrong', 'Error $error');
        }
      } catch (e) {
        Get.snackbar('Error!', 'Error $e');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(backgroundColor: Colors.white),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Text(
                'Reset your passoword',
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.w500,
                  fontSize: 24,
                ),
              ),

              const SizedBox(height: 20),

              Text(
                'Please enter a new password for your account',
                style: TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 20),

              Form(
                key: _formkey,
                child: Column(
                  children: [
                    TextFormField(
                      controller: passwordcontroller,
                      validator: (v) {
                        if (v == null || v.isEmpty) {
                          return 'Enter your password';
                        }
                        if (v.length < 6) {
                          return 'Password must be at least 6 characters';
                        }
                        return null;
                      },
                      decoration: InputDecoration(
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(11),
                          borderSide: BorderSide.none,
                        ),
                        labelText: 'Password',
                        filled: true,
                        fillColor: Colors.grey.shade50,
                        prefixIcon: Icon(Icons.lock_outline),
                        suffixIcon: IconButton(
                          icon: Icon(
                            _obscurePassword
                                ? Icons.visibility_off
                                : Icons.visibility,
                          ),
                          onPressed: () {
                            setState(() {
                              _obscurePassword = !_obscurePassword;
                            });
                          },
                        ),
                      ),
                      obscureText: _obscurePassword,
                    ),

                    const SizedBox(height: 25),

                    TextFormField(
                      controller: confirmpasswordcontroller,
                      validator: (v) {
                        if (v == null || v.isEmpty) {
                          return 'Enter your password';
                        }
                        if (v.length < 6) {
                          return 'Password must be at least 6 characters';
                        }
                        return null;
                      },

                      decoration: InputDecoration(
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(11),
                          borderSide: BorderSide.none,
                        ),
                        filled: true,
                        labelText: 'Confirm Password',
                        fillColor: Colors.grey.shade50,
                        prefixIcon: Icon(Icons.lock_outline),

                        suffixIcon: IconButton(
                          icon: Icon(
                            _obscureconfirmPassword
                                ? Icons.visibility_off
                                : Icons.visibility,
                          ),
                          onPressed: () {
                            setState(() {
                              _obscureconfirmPassword =
                                  !_obscureconfirmPassword;
                            });
                          },
                        ),
                      ),
                      obscureText: _obscureconfirmPassword,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 40),

              ElevatedButton(
                onPressed: forgotpassword,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF6656C0),
                  minimumSize: Size.fromHeight(55),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(11),
                  ),
                ),
                child: Text(
                  'Create New Password',
                  style: TextStyle(color: Colors.white),
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
