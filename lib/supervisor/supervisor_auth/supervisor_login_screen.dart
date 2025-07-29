import 'package:classic_logistics/constants/app_colors.dart';
import 'package:classic_logistics/roots/app_routes.dart';
import 'package:classic_logistics/supervisor/supervisor_auth/Supervisor_otp_verification.dart';
import 'package:classic_logistics/viewmodeles/supervisor_viewmodels/supervisor_send_otp_controller.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';

class SupervisorLoginScreen extends StatefulWidget {
  @override
  _SupervisorLoginScreenState createState() => _SupervisorLoginScreenState();
}

class _SupervisorLoginScreenState extends State<SupervisorLoginScreen> {
  final TextEditingController mobileController = TextEditingController();
  final SupervisorSendOtpController _otpController =
      Get.put(SupervisorSendOtpController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Stack(
        children: [
          _buildBackgroundImage(),
          _buildBlackOverlay(),
          // SafeArea(
          //   child: Padding(
          //     padding: const EdgeInsets.only(left: 8, top: 8),
          //     child: IconButton(
          //       icon:
          //           const Icon(Icons.arrow_back, color: Colors.white, size: 28),
          //       onPressed: () => Navigator.pop(context),
          //     ),
          //   ),
          // ),
          AnimatedPadding(
            duration: const Duration(milliseconds: 300),
            padding: EdgeInsets.only(
              left: 24,
              right: 24,
              bottom: MediaQuery.of(context).viewInsets.bottom,
            ),
            child: SingleChildScrollView(
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const SizedBox(height: 100),
                    const SizedBox(height: 80),
                    _buildWelcomeText(),
                    const SizedBox(height: 10),
                    _buildInstructionText(),
                    const SizedBox(height: 60),
                    _buildPhoneNumberInput(),
                    const SizedBox(height: 20),
                    _buildSendOtpButton(),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            bottom: 20,
            left: 24,
            right: 24,
            child: _buildTermsAndConditions(),
          ),
        ],
      ),
    );
  }

  Widget _buildBackgroundImage() {
    return Container(
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage("lib/assets/images/bg2.png"),
          fit: BoxFit.cover,
        ),
      ),
    );
  }

  Widget _buildBlackOverlay() {
    return Container(
      color: Colors.black.withOpacity(0.7),
    );
  }

  Widget _buildWelcomeText() {
    return const Text(
      'Welcome Back!',
      style: TextStyle(
        color: AppColors.white,
        fontSize: 32,
        fontWeight: FontWeight.bold,
      ),
      textAlign: TextAlign.center,
    );
  }

  Widget _buildInstructionText() {
    return const Text(
      'Enter your phone number to receive an OTP',
      style: TextStyle(
        fontSize: 14,
        color: AppColors.white,
      ),
      textAlign: TextAlign.center,
    );
  }

  Widget _buildPhoneNumberInput() {
    return TextField(
      controller: mobileController,
      keyboardType: TextInputType.phone,
      style: const TextStyle(color: Colors.black, fontSize: 18),
      maxLength: 10,
      decoration: InputDecoration(
        prefixIcon: const Icon(Icons.phone, color: Colors.grey),
        filled: true,
        fillColor: Colors.white,
        hintText: 'Enter your phone number',
        hintStyle: const TextStyle(color: Colors.black45),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      ),
    );
  }

  Widget _buildSendOtpButton() {
    return Obx(() => ElevatedButton(
          onPressed: _otpController.isLoading.value
              ? null
              : () async {
                  final mobile = mobileController.text.trim();

                  if (mobile.isEmpty ||
                      mobile.length != 10 ||
                      int.tryParse(mobile) == null) {
                    Fluttertoast.showToast(
                      msg: "Please enter a valid 10-digit mobile number.",
                      toastLength: Toast.LENGTH_SHORT,
                      gravity: ToastGravity.BOTTOM,
                      backgroundColor: AppColors.alertRed,
                      textColor: Colors.white,
                    );
                    return;
                  }

                  await _otpController.sendOtp(mobile: int.parse(mobile));

                  if (_otpController.errorMessage.value.isEmpty) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => SupervisorOtpVerification(
                          phoneNumber: mobile,
                          otp: '', // API se OTP aaye to yahan bharo
                        ),
                      ),
                    );
                  }
                },
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.orangeAccent,
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 50),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            elevation: 6,
          ),
          child: _otpController.isLoading.value
              ? const CircularProgressIndicator(color: Colors.white)
              : const Text(
                  'Send OTP',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
        ));
  }

  Widget _buildTermsAndConditions() {
    return Text(
      'By continuing, you agree to our Terms and Conditions',
      style: TextStyle(
        fontSize: 12,
        color: Colors.white.withOpacity(0.7),
        fontStyle: FontStyle.italic,
      ),
      textAlign: TextAlign.center,
    );
  }
}
