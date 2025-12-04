import 'package:flutter/material.dart';

class GoogleSignInPage extends StatefulWidget {
  const GoogleSignInPage({super.key});

  @override
  State<GoogleSignInPage> createState() => _GoogleSignInPageState();
}

class _GoogleSignInPageState extends State<GoogleSignInPage> {
  Future<void> signinwithoGoogle() async {}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: Text('welcome to google sign in page')),
    );
  }
}
