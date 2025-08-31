
import 'package:flutter/material.dart';
import 'package:furniture_shop_ui/Intro_Page/intro_page1.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {

    super.initState();

    Future.delayed( Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) =>  IntroPage1()),
      );
    });
  }

  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF00897B), // Same green as your Figma background
      body: Center(
        child: Image.asset(
          'images/logo.png', // Put your downloaded logo here
          width: 150,
          height: 150,
        ),
      ),
    );
  }
}