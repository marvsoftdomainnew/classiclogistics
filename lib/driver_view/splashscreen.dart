import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'package:classic_logistics/constants/api_constants.dart';
import 'package:classic_logistics/roots/app_routes.dart';

class SplashScreen extends StatefulWidget {
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _navigateBasedOnLogin();
  }

  Future<void> _navigateBasedOnLogin() async {
    await Future.delayed(Duration(seconds: 2));
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('auth_token') ?? prefs.getString('token'); // check both keys

    if (token != null && token.isNotEmpty) {
      final isDriver = await _checkDriverProfile(token);
      if (isDriver) {
        await prefs.setString('user_role', 'driver');
        Get.offAllNamed(AppRoutes.driverDashboard);
        return;
      }

      final isEmployee = await _checkEmployeeProfile(token);
      if (isEmployee) {
        await prefs.setString('user_role', 'supervisor');
        Get.offAllNamed(AppRoutes.supervisorDashboard);
        return;
      }

      // token is invalid or expired
      Get.offAllNamed(AppRoutes.onboarding);
    } else {
      Get.offAllNamed(AppRoutes.onboarding);
    }
  }

  Future<bool> _checkDriverProfile(String token) async {
    try {
      final response = await http.get(
        Uri.parse(ApiConstants.driverprofileUrl),
        headers: {
          'Authorization': 'Bearer $token',
          'Accept': 'application/json',
          'Content-Type': 'application/json',
        },
      );
      return response.statusCode == 200;
    } catch (e) {
      print('Driver check error: $e');
      return false;
    }
  }

  Future<bool> _checkEmployeeProfile(String token) async {
    try {
      final response = await http.get(
        Uri.parse(ApiConstants.supervisorprofileUrl),
        headers: {
          'Authorization': 'Bearer $token',
          'Accept': 'application/json',
          'Content-Type': 'application/json',
        },
      );
      return response.statusCode == 200;
    } catch (e) {
      print('Employee check error: $e');
      return false;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset('lib/assets/images/classic.png', height: 100),
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
