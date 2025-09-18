import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:classic_logistics/constants/api_constants.dart';
import 'package:classic_logistics/roots/app_routes.dart';

import '../constants/app_colors.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _setupAnimation();
    _navigateBasedOnLogin();
  }

  void _setupAnimation() {
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );
    _fadeAnimation =
        CurvedAnimation(parent: _controller, curve: Curves.easeInOut);
    _controller.forward();
  }

  Future<void> _navigateBasedOnLogin() async {
    await Future.delayed(const Duration(seconds: 2));
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('auth_token') ?? prefs.getString('token');

    if (token != null && token.isNotEmpty) {
      if (await _checkDriverProfile(token)) {
        await prefs.setString('user_role', 'driver');
        Get.offAllNamed(AppRoutes.driverDashboard);
        return;
      }

      if (await _checkEmployeeProfile(token)) {
        await prefs.setString('user_role', 'supervisor');
        Get.offAllNamed(AppRoutes.supervisorDashboard);
        return;
      }
    }

    // No token or invalid token
    Get.offAllNamed(AppRoutes.onboarding);
  }

  Future<bool> _checkDriverProfile(String token) async {
    try {
      final response = await http.get(
        Uri.parse(ApiConstants.driverprofileUrl),
        headers: _buildHeaders(token),
      );
      return response.statusCode == 200;
    } catch (e) {
      debugPrint('Driver check error: $e');
      return false;
    }
  }

  Future<bool> _checkEmployeeProfile(String token) async {
    try {
      final response = await http.get(
        Uri.parse(ApiConstants.supervisorprofileUrl),
        headers: _buildHeaders(token),
      );
      return response.statusCode == 200;
    } catch (e) {
      debugPrint('Employee check error: $e');
      return false;
    }
  }

  Map<String, String> _buildHeaders(String token) => {
        'Authorization': 'Bearer $token',
        'Accept': 'application/json',
        'Content-Type': 'application/json',
      };

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  // 🎨 Modern Attractive UI
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              // AppColors.primary,
              AppColors.lightSecondary,
              AppColors.lightestPrimary,
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Center(
          child: FadeTransition(
            opacity: _fadeAnimation,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Logo with subtle shadow
                Container(
                  height: 150,
                  width: 150,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.15),
                        blurRadius: 20,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Image.asset(
                      'lib/assets/images/classic.png',
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                const Text(
                  "Classic Logistics",
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: AppColors.appbarcolor,
                    letterSpacing: 1.2,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
