import 'dart:async';
import 'dart:convert';
import 'package:eventup/services/apiservices.dart';
import 'package:eventup/screens/AuthScreen/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:pinput/pinput.dart';

class Verification extends StatefulWidget {
  final String email;
  const Verification(this.email, {super.key});

  @override
  State<Verification> createState() => _VerificationState();
}

class _VerificationState extends State<Verification> {
  final TextEditingController verificationCodeController =
      TextEditingController();

  int remainingSeconds = 60;
  Timer? _timer;
  bool isVerifying = false;
  bool canResend = false;

  @override
  void initState() {
    super.initState();
    startTimer();
  }

  String apiUrl = Apiservices.emailcheck;

  Future<void> sendDataForVerification() async {
    if (verificationCodeController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Enter 6 digit code',
            style: TextStyle(color: Colors.white),
          ),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    setState(() {
      isVerifying = true;
    });

    try {
      final response = await http.post(
        Uri.parse(apiUrl),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "email": widget.email,
          "otp": verificationCodeController.text.trim(),
          "mode": "verify", // same API, but backend checks this field
        }),
      );

      // final data = jsonDecode(response.body);

      dynamic data;
      try {
        data = jsonDecode(response.body);
      } catch (e) {
        print("Non-JSON response: ${response.body}");
        data = {"message": response.body};
      }

      if ((response.statusCode == 200 || response.statusCode == 201) &&
          (data['status'] == true)) {
        // Get.snackbar(
        //   "Verification Successful",
        //   "Welcome ${widget.email}",
        //   snackPosition: SnackPosition.BOTTOM,
        // );
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Verification Successful Welcome !!')),
        );
        await Future.delayed(const Duration(seconds: 1));
        // Navigator.pushReplacementNamed(context, '/login');
        // Get.offNamed('/login');
        Get.off(Login());
      } else {
        // Get.snackbar(
        //   "Verification Failed",
        //   data["message"] ?? "Invalid code",
        //   snackPosition: SnackPosition.BOTTOM,
        // );

        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(data['message'])));
      }
    } catch (e) {
      Get.snackbar("Error", "$e", snackPosition: SnackPosition.BOTTOM);
    } finally {
      setState(() {
        isVerifying = false;
      });
    }
  }

  Future<void> resendCode() async {
    if (!canResend) return;

    try {
      final response = await http.post(
        Uri.parse(apiUrl),
        headers: {
          "Accept": "application/json",
          "Content-Type": "application/json",
        },
        body: jsonEncode({
          "email": widget.email,
          "resend": true, // backend resends OTP for same email
        }),
      );

      // final data = jsonDecode(response.body);

      dynamic data;
      try {
        data = jsonDecode(response.body);
      } catch (e) {
        print("Non-JSON response: ${response.body}");
        data = {"message": response.body};
      }

      if (response.statusCode == 200 || response.statusCode == 201) {
        // Get.snackbar(
        //   "Code Sent",
        //   "New verification code sent to your email",
        //   snackPosition: SnackPosition.BOTTOM,
        // );
        setState(() {
          remainingSeconds = 60;
          canResend = false;
        });
        startTimer();
      } else {
        Get.snackbar(
          "Error",
          data["message"] ?? "Failed to resend code",
          snackPosition: SnackPosition.BOTTOM,
        );
      }
    } catch (e) {
      Get.snackbar("Error", "$e", snackPosition: SnackPosition.BOTTOM);
    }
  }

  void startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (remainingSeconds > 0) {
        setState(() => remainingSeconds--);
      } else {
        timer.cancel();
        setState(() => canResend = true);
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    verificationCodeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final PinTheme defaultTheme = PinTheme(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(11),
        color: Colors.grey.shade50,
        border: Border.all(color: Colors.grey.shade300),
      ),
      height: 50,
      width: 60,
      textStyle: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
    );

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(backgroundColor: Colors.white, elevation: 0),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            const SizedBox(height: 30),
            const Text(
              'Verification Code',
              style: TextStyle(
                color: Colors.black87,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'We have sent a verification code to your email',
              style: TextStyle(color: Colors.grey),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 30),
            Text(
              widget.email,
              style: const TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 40),

            Pinput(
              length: 6,
              controller: verificationCodeController,
              keyboardType: TextInputType.number,
              defaultPinTheme: defaultTheme,
              focusedPinTheme: defaultTheme.copyBorderWith(
                border: Border.all(color: Colors.blue, width: 2.0),
              ),
              errorPinTheme: defaultTheme.copyBorderWith(
                border: Border.all(color: Colors.red, width: 2.0),
              ),
            ),

            const SizedBox(height: 30),

            TextButton(
              onPressed: canResend ? resendCode : null,
              child: Text(
                canResend
                    ? "Didn't get it? Resend now"
                    : "Resend code in $remainingSeconds sec",
                style: const TextStyle(
                  fontSize: 16,
                  color: Color(0xFF6656C0),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 50),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF6656C0),
                minimumSize: const Size.fromHeight(55),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(11),
                ),
              ),
              onPressed: isVerifying ? null : sendDataForVerification,
              child: isVerifying
                  ? const CircularProgressIndicator(color: Colors.white)
                  : const Text(
                      'Verify',
                      style: TextStyle(color: Colors.white, fontSize: 18),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
