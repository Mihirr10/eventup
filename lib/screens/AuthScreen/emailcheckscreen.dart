import 'dart:convert';

import 'package:eventup/repository/apiservices.dart';
import 'package:eventup/screens/AuthScreen/verificationpageforpassword.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class Emailcheck extends StatefulWidget {
  const Emailcheck({super.key});

  @override
  State<Emailcheck> createState() => _EmailcheckState();
}

class _EmailcheckState extends State<Emailcheck> {
  final _formkey = GlobalKey<FormState>();
  TextEditingController emailcontroller = TextEditingController();
  // bool _isloading = false;

  @override
  void dispose() {
    // TODO: implement dispose
    emailcontroller.dispose();
    super.dispose();
  }

  Future<void> forgetPassword() async {
    if (!_formkey.currentState!.validate()) return;

    // setState(() {
    //   _isloading = true;
    // });

    String apiUrl = Apiservices.forget;

    try {
      final response = await http.post(
        Uri.parse(apiUrl),
        headers: {
          "Accept": "application/json",
          "Content-Type": "application/json",
        },
        body: jsonEncode({"email": emailcontroller.text.trim()}),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        // final data = jsonDecode(response.body);

        await Future.delayed(const Duration(seconds: 1));
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) =>
                VerificationForPassword(emailcontroller.text.trim()),
          ),
        );
      } else {
        final error = jsonDecode(response.body);

        Get.snackbar('Please Enter Correct Details', '${error['message']}');
      }
    } catch (e) {
      Get.snackbar(
        'Something went wrong',
        '$e exception occured',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
    // } finally {
    //   setState(() {
    //     _isloading = false;
    //   });
    // }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.white),
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Text(
                'Forgot Password',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 24,
                  fontWeight: FontWeight.w500,
                ),
              ),

              SizedBox(height: 20),
              Text(
                '''Please enter the email address associated 
                        with your account''',
                style: TextStyle(color: Colors.grey),
              ),

              SizedBox(height: 40),

              Form(
                key: _formkey,
                child: TextFormField(
                  controller: emailcontroller,
                  validator: (v) =>
                      v == null || v.trim().isEmpty ? 'Enter your email' : null,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderSide: BorderSide.none,
                      borderRadius: BorderRadius.circular(11),
                    ),
                    filled: true,
                    fillColor: Colors.grey.shade50,
                    prefixIcon: Icon(Icons.email_outlined, color: Colors.grey),
                  ),
                ),
              ),

              const SizedBox(height: 150),

              ElevatedButton(
                onPressed: forgetPassword,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF6656C0),
                  minimumSize: Size.fromHeight(55),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadiusGeometry.circular(11),
                  ),
                ),
                child: Text(
                  'Send me Email',
                  style: TextStyle(color: Colors.white, fontSize: 16),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
