import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'Otppage.dart';
import '../supervisor/supervisorlogin.dart';
import 'package:logisticdriverapplication/vendorpannel/vendorlogin.dart';

class PhoneNumberScreen extends StatefulWidget {
  @override
  _PhoneNumberScreenState createState() => _PhoneNumberScreenState();
}

class _PhoneNumberScreenState extends State<PhoneNumberScreen> {
  final TextEditingController _mobileController = TextEditingController();


  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.blueGrey[900],
        body: Stack(
          children: [
            _buildBackgroundGradient(),
            Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    _buildWelcomeText(),
                    const SizedBox(height: 15),
                    _buildInstructionText(),
                    const SizedBox(height: 30),
                    _buildPhoneNumberInput(),
                    const SizedBox(height: 20),
                    _buildSendOtpButton(),
                    const SizedBox(height: 30),
                    _buildLoginOptions(),
                    const SizedBox(height: 20),
                    _buildTermsAndConditions(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBackgroundGradient() {
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage("lib/assets/images/2.png"),
          fit: BoxFit.cover,
        ),
      ),
    );
  }

  Widget _buildWelcomeText() {
    return const Text(
      'Welcome Back!',
      style: TextStyle(
        color: Colors.white,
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
        fontSize: 16,
        color: Colors.white70,
      ),
      textAlign: TextAlign.center,
    );
  }

  Widget _buildPhoneNumberInput() {
    return TextField(
      controller: _mobileController,
      keyboardType: TextInputType.phone,
      style: const TextStyle(color: Colors.white, fontSize: 18),
      decoration: InputDecoration(
        prefixIcon: const Icon(Icons.phone, color: Colors.white),
        filled: true,
        fillColor: Colors.grey,
        hintText: 'Enter your phone number',
        hintStyle: const TextStyle(color: Colors.white70),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      ),
    );
  }

  Widget _buildSendOtpButton() {
    return ElevatedButton(
      onPressed: () {
        Navigator.push(context, MaterialPageRoute(builder: (context)=>OtpScreen(phoneNumber: '', otp: '')));
        // final phoneNumber = _mobileController.text.trim();
        // final otp = "1234"; // You can replace this with dynamic OTP generation logic
        // sendOtp(phoneNumber, otp);
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.orangeAccent,
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 50),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        elevation: 5,
      ),
      child: const Text(
        'Send OTP',
        style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _buildLoginOptions() {
    return Column(
      children: [
        _buildLoginButton('Supervisor Login', Icons.person, Supervisorlogin()),
        const SizedBox(height: 15),
        _buildLoginButton('Vendor Login', Icons.store, LoginScreenVendor()),
      ],
    );
  }

  Widget _buildLoginButton(String text, IconData icon, Widget route) {
    return ElevatedButton(
      onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => route)),
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.blueGrey[800],
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 40),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        elevation: 5,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: Colors.white),
          const SizedBox(width: 10),
          Text(
            text,
            style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  Widget _buildTermsAndConditions() {
    return const Text(
      'By continuing, you agree to our Terms and Conditions',
      style: TextStyle(fontSize: 12, color: Colors.white70),
      textAlign: TextAlign.center,
    );
  }
}
