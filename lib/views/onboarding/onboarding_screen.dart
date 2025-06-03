import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:classic_logistics/constants/app_colors.dart';
import 'package:classic_logistics/roots/app_routes.dart';
import 'package:get_storage/get_storage.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class OnboardingScreen extends StatefulWidget {
  @override
  _OnboardingScreenState createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int currentPage = 0;
  final box = GetStorage();

  List<Map<String, String>> onboardingData = [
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
  // @override
  // void initState() {
  //   super.initState();

  //   // Check login status
  //   Future.delayed(Duration.zero, () {
  //     final token = box.read('token');
  //     if (token != null && token.toString().isNotEmpty) {
  //       Get.offAllNamed(AppRoutes.driverDashboard);
  //     }
  //   });
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          PageView.builder(
              controller: _pageController,
              itemCount: onboardingData.length,
              onPageChanged: (index) {
                setState(() {
                  currentPage = index;
                });
              },
              itemBuilder: (context, index) {
                return Stack(
                  children: [
                    // Background Image with Blur
                    Stack(
                      children: [
                        Image.asset(
                          onboardingData[index]['image']!,
                          fit: BoxFit.cover,
                          width: double.infinity,
                          height: double.infinity,
                        ),
                        Container(
                          color: Colors.black.withOpacity(0.2),
                        ),
                      ],
                    ),

                    // Text Content ABOVE blur
                    Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 30, vertical: 60),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          SizedBox(height: 60),
                          Text(
                            onboardingData[index]['title']!,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                              color: AppColors.white,
                            ),
                          ),
                          SizedBox(height: 20),
                          Text(
                            onboardingData[index]['description']!,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 18,
                              color: AppColors.white,
                            ),
                          ),
                          Spacer(),
                        ],
                      ),
                    ),
                  ],
                );
              }),

          // Page Indicator
          Positioned(
            bottom: 120,
            left: 0,
            right: 0,
            child: Center(
              child: SmoothPageIndicator(
                controller: _pageController,
                count: onboardingData.length,
                effect: ExpandingDotsEffect(
                  dotHeight: 8,
                  dotWidth: 8,
                  activeDotColor: Colors.white,
                ),
              ),
            ),
          ),

          // Skip and Next/Get Started Buttons
          Positioned(
            bottom: 40,
            left: 20,
            right: 20,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Skip Button
                TextButton(
                  onPressed: () {
                    Get.offAndToNamed(AppRoutes.driverLogin);
                  },
                  child: Text(
                    'Skip',
                    style: TextStyle(
                      color: AppColors.white,
                      fontSize: 18,
                    ),
                  ),
                ),
                // Next or Get Started Button
                TextButton(
                  onPressed: () {
                    if (currentPage == onboardingData.length - 1) {
                      Get.offAndToNamed(AppRoutes.driverLogin);
                    } else {
                      _pageController.nextPage(
                        duration: Duration(milliseconds: 500),
                        curve: Curves.ease,
                      );
                    }
                  },
                  child: Text(
                    currentPage == onboardingData.length - 1
                        ? 'Get Started'
                        : 'Next',
                    style: TextStyle(
                      color: AppColors.white,
                      fontSize: 18,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
