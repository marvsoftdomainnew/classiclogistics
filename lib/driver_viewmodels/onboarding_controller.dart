import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:classic_logistics/roots/app_routes.dart';

class OnboardingController extends GetxController {
  final pageController = PageController();
  final currentPage = 0.obs;

  final onboardingData = [
    {
      "image": "lib/assets/images/1.png",
      "title": "Welcome to Our App",
      "description": "Experience the best way to stay connected."
    },
    {
      "image": "lib/assets/images/2.png",
      "title": "Seamless Connectivity",
      "description":
          "Stay connected with your drivers, fleet, and customers in real-time for smooth logistics operations."
    },
    {
      "image": "lib/assets/images/4.png",
      "title": "Start Your Journey",
      "description": "Let's get started and explore amazing features."
    },
  ];

  @override
  void onInit() {
    super.onInit();
    _checkLoginStatus();
  }

  Future<void> _checkLoginStatus() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('auth_token');
    final onboardingSeen = prefs.getBool('onboarding_seen') ?? false;

    await Future.delayed(Duration(milliseconds: 1000)); // Optional splash delay

    if (token != null && token.isNotEmpty) {
      Get.offAllNamed(AppRoutes.driverDashboard);
    } else if (onboardingSeen) {
      Get.offAllNamed(AppRoutes.driverLogin);
    }
    // else stay on onboarding
  }

  void onPageChanged(int index) {
    currentPage.value = index;
  }

  void skip() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('onboarding_seen', true);
    Get.offAndToNamed(AppRoutes.driverLogin);
  }

  void next() {
    if (currentPage.value == onboardingData.length - 1) {
      skip();
    } else {
      pageController.nextPage(
        duration: Duration(milliseconds: 500),
        curve: Curves.ease,
      );
    }
  }

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }
}
