import 'package:classic_logistics/functions/driver_functions/driver_login_function.dart';
import 'package:classic_logistics/supervisor/supervisor_auth/supervisor_login_screen.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import '../../constants/app_colors.dart';
import 'driver_otp_verification_screen.dart';

class DriverLoginScreen extends StatefulWidget {
  @override
  _DriverLoginScreenState createState() => _DriverLoginScreenState();
}

class _DriverLoginScreenState extends State<DriverLoginScreen> {
  final TextEditingController mobileController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false, // Don't resize the background
      body: Stack(
        children: [
          _buildBackgroundImage(),
          _buildBlackOverlay(),

          // Foreground scrollable content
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
                    _buildLoginOptionsRow(),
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

          // Fixed Terms & Conditions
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
          image: AssetImage("lib/assets/images/2.png"),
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
    return ElevatedButton(
      onPressed: () async {
        final mobile = mobileController.text.trim();
        if (mobile.isEmpty) {
          Fluttertoast.showToast(
            msg: "Mobile number cannot be empty.",
            toastLength: Toast.LENGTH_SHORT,
            gravity: ToastGravity.BOTTOM,
            backgroundColor: AppColors.alertRed,
            textColor: Colors.white,
          );
          return;
        }

        if (mobile.length != 10) {
          Fluttertoast.showToast(
            msg: "Invalid mobile number.",
            toastLength: Toast.LENGTH_SHORT,
            gravity: ToastGravity.BOTTOM,
            backgroundColor: AppColors.errorRed,
            textColor: Colors.white,
          );
          return;
        }

        String? otp = await loginWithMobile(mobile);

        if (otp != null) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => DriverOtpVerificationScreen(
                phoneNumber: mobile,
                otp: otp,
              ),
            ),
          );
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text("Failed to receive OTP. Please try again.")),
          );
        }
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.orangeAccent,
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 50),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        elevation: 6,
      ),
      child: const Text(
        'Send OTP',
        style: TextStyle(
          color: Colors.white,
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildLoginOptionsRow() {
    return Row(
      children: [
        Expanded(
          child: _buildLoginCard(
            icon: Icons.person_outline,
            label: 'Supervisor',
            onTap: () => Navigator.push(context,
                MaterialPageRoute(builder: (_) => SupervisorLoginScreen())),
          ),
        ),
        // const SizedBox(width: 16),
        // Expanded(
        //   child: _buildLoginCard(
        //     icon: Icons.store_mall_directory,
        //     label: 'Vendor',
        //     onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => LoginScreenVendor())),
        //   ),
        // ),
      ],
    );
  }

  Widget _buildLoginCard({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 20),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFF4B6CB7), Color(0xFF182848)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black26,
              blurRadius: 8,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 30, color: Colors.white),
            const SizedBox(height: 10),
            Text(
              label,
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w600,
                fontSize: 16,
              ),
            ),
          ],
        ),
      ),
    );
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
