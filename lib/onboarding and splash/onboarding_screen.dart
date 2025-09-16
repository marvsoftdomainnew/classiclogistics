import 'package:classic_logistics/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:classic_logistics/viewmodeles/driver_viewmodels/onboarding_controller.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final OnboardingController controller = Get.put(OnboardingController());

 Widget _buildCarousel() {
  return Stack(
    children: [
      // Image carousel
      PageView.builder(
        controller: _pageController,
        itemCount: controller.onboardingData.length,
        onPageChanged: (index) {
          setState(() => _currentPage = index);
        },
        itemBuilder: (context, index) {
          return Image.asset(
            controller.onboardingData[index]["image"]!,
            fit: BoxFit.cover,
            width: double.infinity,
            height: double.infinity,
          );
        },
      ),

      // Skip button on top-right of the image
      SafeArea(
        child: Align(
          alignment: Alignment.topRight,
          child: Padding(
            padding: const EdgeInsets.only(top: 12, right: 16),
            child: _currentPage == controller.onboardingData.length - 1
                ? const SizedBox.shrink()
                : ElevatedButton(
                    onPressed: controller.skip,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.appbarcolor,
                      foregroundColor: AppColors.white,
                      elevation: 3,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      minimumSize: Size(0, 30)
                    ),
                    child: Text(
                      "Skip",
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
          ),
        ),
      ),
    ],
  );
}


  Widget _buildIndicators(double width) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        controller.onboardingData.length,
        (index) => AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          margin: const EdgeInsets.symmetric(horizontal: 4),
          height: 6,
          width: _currentPage == index ? 28 : 12,
          decoration: BoxDecoration(
            color: _currentPage == index
                ? AppColors.appbarcolor
                : Colors.grey.shade400,
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }

  Widget _buildContent(double width, double height) {
    final data = controller.onboardingData[_currentPage];
    final isLastPage = _currentPage == controller.onboardingData.length - 1;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: width * 0.06,
        vertical: height * 0.03,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(width * 0.06)),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 16,
            offset: const Offset(0, -6),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Title
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 500),
            child: Text(
              data["title"]!,
              key: ValueKey(data["title"]),
              style: TextStyle(
                fontSize: width * 0.055,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(height: 8),

          // Description
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 500),
            child: Text(
              data["description"]!,
              key: ValueKey(data["description"]),
              maxLines: 2,
              style: TextStyle(
                fontSize: width * 0.04,
                color: Colors.black54,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          SizedBox(height: height * 0.03),

          // Next / Get Started button
          SizedBox(
            width: double.infinity,
            height: height * 0.065,
            child: ElevatedButton(
              onPressed: () {
                if (isLastPage) {
                  controller.skip(); // 👉 Navigate when finished
                } else {
                  _pageController.nextPage(
                    duration: const Duration(milliseconds: 500),
                    curve: Curves.easeInOut,
                  );
                }
              },
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.zero,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(width * 0.04),
                ),
                elevation: 0,
              ),
              child: Ink(
                decoration: BoxDecoration(
                  color: AppColors.appbarcolor,
                  borderRadius: BorderRadius.circular(width * 0.04),
                ),
                child: Center(
                  child: Text(
                    isLastPage ? "Get Started" : "Next",
                    style: TextStyle(
                      fontSize: width * 0.045,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final width = size.width;
    final height = size.height;

    bool isTablet = width > 600;
    bool isLandscape =
        MediaQuery.of(context).orientation == Orientation.landscape;

    return Scaffold(
      body: Stack(
        children: [
          // Gradient background
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.white, Color(0xFFF5F5F5)],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),

          isTablet && isLandscape
              ? Row(
                  children: [
                    Expanded(child: _buildCarousel()),
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const SizedBox(height: 24),
                          _buildIndicators(width),
                          const SizedBox(height: 32),
                          _buildContent(width / 2, height),
                        ],
                      ),
                    ),
                  ],
                )
              : Column(
                  children: [
                    Expanded(flex: 4, child: _buildCarousel()),
                    const SizedBox(height: 12),
                    _buildIndicators(width),
                    const SizedBox(height: 12),
                    _buildContent(width, height),
                  ],
                ),
        ],
      ),
    );
  }
}
