import 'package:classic_logistics/roots/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:shared_preferences/shared_preferences.dart';

class OnboardingController extends GetxController {
  final pageController = PageController();
  final currentPage = 0.obs;

  final onboardingData = [
    {
      "image": "lib/assets/images/clt-01.png",
      "title": "Welcome to Our App",
      "description": "Experience the best way to stay connected."
    },
    {
      "image": "lib/assets/images/clt-02.png",
      "title": "Seamless Connectivity",
      "description":
          "Stay connected with your drivers, fleet, and customers in real-time for smooth logistics operations."
    },
    {
      "image": "lib/assets/images/clt-03.png",
      "title": "Start Your Journey",
      "description": "Let's get started and explore amazing features."
    },
  ];

  void onPageChanged(int index) {
    currentPage.value = index;
  }

  void skip() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('onboarding_seen', true);
    Get.offAndToNamed(AppRoutes.roleScreeen);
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
