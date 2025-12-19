import 'package:eventup/main.dart';
import 'package:eventup/screens/AuthScreen/login.dart';
import 'package:eventup/screens/AuthScreen/signup.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class GetStartedScreen extends StatefulWidget {
  const GetStartedScreen({super.key});

  @override
  State<GetStartedScreen> createState() => _GetstartedscreenState();
}

class _GetstartedscreenState extends State<GetStartedScreen> {
  bool _didPrecache = false;

  static const _icons = [
    'assets/google.png',
    'assets/communication.png',
    'assets/apple.png',
  ];

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_didPrecache) {
      for (final path in _icons) {
        precacheImage(AssetImage(path), context);
      }
      _didPrecache = true;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 24.w),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(height: 110.h),

                Text(
                  'Eventup',
                  style: GoogleFonts.merriweather(
                    fontSize: 40.sp,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF7F51D4),
                  ),
                ),

                SizedBox(height: 80.h),

                InkWell(
                  onTap: () {
                    rootScaffoldMessengerKey.currentState?.showSnackBar(
                      SnackBar(
                        content: Row(
                          children: const [
                            Icon(Icons.check_circle, color: Colors.white),
                            SizedBox(width: 8),
                            Text("This works now!"),
                          ],
                        ),
                        behavior: SnackBarBehavior.floating,
                        margin: EdgeInsets.fromLTRB(
                          16,
                          0,
                          16,
                          80,
                        ), // 👈 above bottom nav
                        backgroundColor: const Color(0xFF6656C0),
                        duration: const Duration(seconds: 2),
                      ),
                    );
                  },

                  child: Text(
                    "Let's Get Started",
                    style: GoogleFonts.merriweather(
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                      fontSize: 22.sp,
                    ),
                  ),
                ),

                SizedBox(height: 15.h),

                Text(
                  "Sign up or log in to see what's happening near you.",
                  textAlign: TextAlign.center,
                  style: GoogleFonts.merriweather(
                    color: Colors.grey.shade500,
                    fontSize: 15.sp,
                  ),
                ),

                SizedBox(height: 55.h),

                SizedBox(
                  width: double.infinity,
                  height: 60.h,
                  child: ElevatedButton(
                    onPressed: () => Get.to(() => const Login()),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF6656C0),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                    ),
                    child: Text(
                      'Get Started',
                      style: GoogleFonts.merriweather(
                        color: Colors.white,
                        fontSize: 18.sp,
                      ),
                    ),
                  ),
                ),

                SizedBox(height: 30.h),

                Row(
                  children: [
                    const Expanded(child: Divider(thickness: 1)),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 8.w),
                      child: Text(
                        'Or sign in with',
                        style: GoogleFonts.merriweather(
                          color: Colors.grey.shade500,
                          fontSize: 14.sp,
                        ),
                      ),
                    ),
                    const Expanded(child: Divider(thickness: 1)),
                  ],
                ),

                SizedBox(height: 50.h),

                /// Social Icons
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _SocialIcon(assetPath: 'assets/google.png', size: 15.w),
                    SizedBox(width: 20.w),
                    _SocialIcon(
                      assetPath: 'assets/communication.png',
                      size: 20.w,
                    ),
                    SizedBox(width: 20.w),
                    _SocialIcon(assetPath: 'assets/apple.png', size: 18.w),
                  ],
                ),

                SizedBox(height: 110.h),

                /// Signup link
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Don't have an account?",
                      style: GoogleFonts.merriweather(
                        fontSize: 15.sp,
                        color: Colors.black,
                      ),
                    ),
                    TextButton(
                      onPressed: () => Get.to(() => const Signup()),
                      child: Text(
                        "Sign Up",
                        style: GoogleFonts.merriweather(
                          fontSize: 15.sp,
                          color: const Color(0xFF6656C0),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 20.h),
              ],
            ),
          ),
        ),
      ),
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
      padding: EdgeInsets.all(2.w),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(width: 1.w, color: Colors.grey.shade300),
      ),
      child: CircleAvatar(
        radius: 25.r,
        backgroundColor: Colors.grey.shade100,
        child: ClipOval(
          child: Image.asset(
            assetPath,
            width: size,
            height: size,
            fit: BoxFit.contain,
          ),
        ),
      ),
    );
  }
}
