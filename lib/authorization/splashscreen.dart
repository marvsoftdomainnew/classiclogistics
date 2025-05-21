
import 'package:flutter/material.dart';
import 'onboardingscreen.dart';

class SplashScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // Delay navigation to the onboarding screen
    Future.delayed(Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => OnboardingScreen()),
      );
    });

    return SafeArea(
      child: Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset('lib/assets/images/classic.png', height: 100),
              SizedBox(height: 50),
              CircularProgressIndicator(),
            ],
          ),
        ),
      ),
    );
  }
}



