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
  late PageController _pageController;
  int _currentPage = 0;
  final OnboardingController controller = Get.put(OnboardingController());

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onPageChanged(int index) {
    setState(() => _currentPage = index);
  }

  void _nextPage() {
    if (_currentPage < controller.onboardingData.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    } else {
      controller.skip();
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isTablet = size.width > 600;
    final isLandscape = size.width > size.height;

    return Scaffold(
      body: SafeArea(
        child: isTablet && isLandscape
            ? _buildTabletLayout(size)
            : _buildMobileLayout(size),
      ),
    );
  }

  // ✅ Mobile / portrait layout
  Widget _buildMobileLayout(Size size) {
    return Stack(
      children: [
        Positioned.fill(child: _buildImageCarousel()),

        // ✅ Skip button hamesha top-right me
        Positioned(
          top: 16,
          right: 16,
          child: _buildSkipButton(),
        ),

        // Overlayed content bottom me
        Align(
          alignment: Alignment.bottomCenter,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: 16),
              _buildPageIndicators(),
              const SizedBox(height: 12),
              _buildContentCard(size.width),
            ],
          ),
        ),
      ],
    );
  }

  // ✅ Tablet / landscape layout
  Widget _buildTabletLayout(Size size) {
    return Row(
      children: [
        Expanded(flex: 3, child: _buildImageCarousel()),
        Expanded(
          flex: 2,
          child: Stack(
            children: [
              Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _buildPageIndicators(),
                    const SizedBox(height: 40),
                    _buildContentCard(size.width * 0.4),
                  ],
                ),
              ),
              // ✅ Skip button top-right me
              Positioned(
                top: 16,
                right: 16,
                child: _buildSkipButton(),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // ✅ Carousel
  Widget _buildImageCarousel() {
    return PageView.builder(
      controller: _pageController,
      onPageChanged: _onPageChanged,
      itemCount: controller.onboardingData.length,
      itemBuilder: (context, index) {
        return Image.asset(
          controller.onboardingData[index]["image"]!,
          fit: BoxFit.cover,
        );
      },
    );
  }

  // ✅ Skip button (hidden on last page)
  Widget _buildSkipButton() {
    if (_currentPage == controller.onboardingData.length - 1) {
      return const SizedBox.shrink();
    }

    return TextButton(
      style: TextButton.styleFrom(
        backgroundColor: AppColors.appbarcolor,
        foregroundColor: AppColors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 20),
        minimumSize: const Size(10, 30),
      ),
      onPressed: controller.skip,
      child: const Text(
        "Skip",
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  // ✅ Page indicators
  Widget _buildPageIndicators() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        controller.onboardingData.length,
        (index) => Container(
          margin: const EdgeInsets.symmetric(horizontal: 4),
          height: 6,
          width: _currentPage == index ? 24 : 8,
          decoration: BoxDecoration(
            color: _currentPage == index
                ? AppColors.appbarcolor
                : Colors.white.withOpacity(0.4),
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }

  // ✅ Content card
  Widget _buildContentCard(double width) {
    final data = controller.onboardingData[_currentPage];
    final isLastPage = _currentPage == controller.onboardingData.length - 1;

    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(24),
      width: width,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        color: Colors.white.withOpacity(0.7),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Title
          Text(
            data["title"]!,
            style: TextStyle(
              fontSize: width * 0.055,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 12),

          // Description
          Text(
            data["description"]!,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: width * 0.04,
              color: Colors.black54,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 24),

          // Button
          _buildActionButton(isLastPage, width),
        ],
      ),
    );
  }

  // ✅ Gradient action button
  Widget _buildActionButton(bool isLastPage, double width) {
    return GestureDetector(
      onTap: _nextPage,
      child: Container(
        width: double.infinity,
        height: 52,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              AppColors.appbarcolor,
              AppColors.appbarcolor.withOpacity(0.8)
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: AppColors.appbarcolor.withOpacity(0.3),
              blurRadius: 12,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Center(
          child: Text(
            isLastPage ? "Get Started" : "Continue",
            style: TextStyle(
              fontSize: width * 0.045,
              fontWeight: FontWeight.w700,
              color: Colors.white,
              letterSpacing: 0.5,
            ),
          ),
        ),
      ),
    );
  }
}
