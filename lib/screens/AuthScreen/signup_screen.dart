import 'dart:convert';

import 'package:eventup/services/apiservices.dart';
import 'package:eventup/screens/AuthScreen/login_screen.dart';
import 'package:eventup/screens/AuthScreen/verification_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:http/http.dart' as http;

class Signup extends StatefulWidget {
  const Signup({super.key});

  @override
  State<Signup> createState() => _SignupState();
}

class _SignupState extends State<Signup> {
  final _formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  List<dynamic> users = [];
  String error = '';
  bool _isLoading = false;
  bool _obscurePassword = true;

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  Future<void> signup() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _isLoading = true;
    });

    String apiUrl = Apiservices.signup;

    try {
      final response = await http.post(
        Uri.parse(apiUrl),
        headers: {
          "Accept": "application/json",
          "Content-Type": "application/json",
        },
        body: jsonEncode({
          "name": nameController.text.trim(),
          "email": emailController.text.trim(),
          "password": passwordController.text.trim(),
        }),
      );

      final data = jsonDecode(response.body);
      if ((response.statusCode == 200 || response.statusCode == 201)) {
        // Get.snackbar(
        //   'Sign up successfull ',
        //   'Welcome ',
        //   snackPosition: SnackPosition.BOTTOM,
        // );
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(data['message']), backgroundColor: Colors.red),
        );
        // Get.showSnackbar(
        //   GetSnackBar(
        //     title: 'Sign up succesfull',
        //     message: 'welcome',
        //     snackPosition: SnackPosition.BOTTOM,
        //   ),
        // );

        // final prefs = await SharedPreferences.getInstance();

        // prefs.setString("name", data[data['name']]);

        await Future.delayed(const Duration(seconds: 1));
        // Navigator.pushNamed(context, '/login');
        // Navigator.push(
        //   context,
        //   MaterialPageRoute(
        //     builder: (_) => Verification(emailController.text.trim()),
        //   ),
        // );

        Get.to(Verification(emailController.text.trim()));
      } else {
        final error = jsonDecode(response.body);
        print(error);
        // Get.showSnackbar(
        //   GetSnackBar(
        //     title: 'Error',
        //     message: '${error['message']}',
        //     snackPosition: SnackPosition.BOTTOM,
        //     duration: Duration(seconds: 3),
        //   ),
        // );
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('$error')));
        // Get.snackbar('Error', 'Error ${error['message']}');
        // Future.delayed(Duration(milliseconds: 200), () {
        //   Get.snackbar("Error", "${error['message']}");
        // });
      }
    } catch (e) {
      // Get.snackbar(
      //   'Something went wrong',
      //   '$e exception occured',
      //   snackPosition: SnackPosition.BOTTOM,
      // );
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('$e')));
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final inputDecoration = InputDecoration(
      filled: true,
      fillColor: Colors.grey.shade100,
      prefixIconColor: Colors.grey,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15.r),
        borderSide: BorderSide.none,
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15.r),
        borderSide: const BorderSide(color: Colors.red),
      ),
    );

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(backgroundColor: Colors.white, elevation: 0),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            physics: const BouncingScrollPhysics(),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  Text(
                    'Create an account',
                    style: GoogleFonts.merriweather(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF1C1C1C),
                    ),
                  ),
                  SizedBox(height: 35.h),

                  _buildTextField(
                    controller: nameController,
                    hintText: 'Your name',
                    icon: Icons.person_outline,
                    validator: (v) => v == null || v.trim().isEmpty
                        ? 'Enter your name'
                        : null,
                  ),
                  SizedBox(height: 20.h),

                  _buildTextField(
                    controller: emailController,
                    hintText: 'Email',
                    icon: Icons.email_outlined,
                    keyboardType: TextInputType.emailAddress,
                    validator: (v) => v == null || v.trim().isEmpty
                        ? 'Enter your email'
                        : null,
                  ),
                  SizedBox(height: 20.h),

                  TextFormField(
                    controller: passwordController,
                    obscureText: _obscurePassword,
                    validator: (v) {
                      if (v == null || v.isEmpty) return 'Enter your password';
                      if (v.length < 6) {
                        return 'Password must be at least 6 characters';
                      }
                      return null;
                    },
                    decoration: inputDecoration.copyWith(
                      hintText: 'Password',
                      prefixIcon: const Icon(Icons.lock_outline),
                      suffixIcon: IconButton(
                        icon: Icon(
                          _obscurePassword
                              ? Icons.visibility_off_outlined
                              : Icons.visibility_outlined,
                          color: Colors.grey,
                        ),
                        onPressed: () {
                          setState(() => _obscurePassword = !_obscurePassword);
                        },
                      ),
                    ),
                  ),

                  SizedBox(height: 40.h),

                  ElevatedButton(
                    onPressed: _isLoading ? null : signup,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF6656C0),
                      minimumSize: Size.fromHeight(50.h),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                    ),
                    child: _isLoading
                        ? SizedBox(
                            width: 25.w,
                            height: 25.h,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          )
                        : Text(
                            'Sign Up',
                            style: GoogleFonts.merriweather(
                              color: Colors.white,
                              fontSize: 18.sp,
                            ),
                          ),
                  ),

                  SizedBox(height: 30.h),

                  const _DividerText(text: 'Or sign up with'),
                  SizedBox(height: 35.h),

                  const _SocialLoginRow(),

                  SizedBox(height: 20.h),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Already have an account?',
                        style: GoogleFonts.merriweather(
                          color: Colors.black,
                          fontSize: 15.sp,
                        ),
                      ),
                      TextButton(
                        onPressed: () => Get.off(Login()),
                        child: Text(
                          'Log in',
                          style: GoogleFonts.merriweather(
                            color: const Color(0xFF6656C0),
                            fontWeight: FontWeight.bold,
                            fontSize: 15.sp,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hintText,
    required IconData icon,
    String? Function(String?)? validator,
    TextInputType? keyboardType,
  }) {
    return TextFormField(
      controller: controller,
      validator: validator,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        hintText: hintText,
        prefixIcon: Icon(icon),
        filled: true,
        fillColor: Colors.grey.shade100,
        prefixIconColor: Colors.grey,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15.r),
          borderSide: BorderSide.none,
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15.r),
          borderSide: const BorderSide(color: Colors.red),
        ),
      ),
    );
  }
}

class _DividerText extends StatelessWidget {
  final String text;
  const _DividerText({required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Expanded(child: Divider(thickness: 1)),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0),
          child: Text(
            text,
            style: GoogleFonts.merriweather(color: Colors.grey.shade500),
          ),
        ),
        const Expanded(child: Divider(thickness: 1)),
      ],
    );
  }
}

class _SocialLoginRow extends StatelessWidget {
  const _SocialLoginRow();

  static const _icons = [
    'assets/google.png',
    'assets/communication.png',
    'assets/apple.png',
  ];

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: _icons
          .map(
            (path) => Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: _SocialIcon(assetPath: path, size: 20),
            ),
          )
          .toList(),
    );
  }
}

class _SocialIcon extends StatelessWidget {
  final String assetPath;
  final double size;
  const _SocialIcon({required this.assetPath, required this.size});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(width: 1, color: Colors.grey.shade300),
      ),
      child: CircleAvatar(
        radius: 25.r,
        backgroundColor: Colors.grey.shade100,
        child: ClipOval(
          child: Image.asset(
            assetPath,
            width: size.w,
            height: size.h,
            fit: BoxFit.contain,
          ),
        ),
      ),
    );
  }
}
