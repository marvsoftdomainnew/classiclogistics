import 'package:classic_logistics/utils/util.dart';
import 'package:classic_logistics/viewmodeles/driver_viewmodels/otp_verification_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pinput/pinput.dart';

class DriverOtpVerificationScreen extends StatefulWidget {
  final String phoneNumber;

  DriverOtpVerificationScreen({required this.phoneNumber});

  @override
  _DriverOtpVerificationScreen createState() => _DriverOtpVerificationScreen();
}

class _DriverOtpVerificationScreen extends State<DriverOtpVerificationScreen> {
  final TextEditingController otpController = TextEditingController();
  final OtpVerificationController _otpVerificationController =
      Get.put(OtpVerificationController());

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final defaultPinTheme = PinTheme(
      width: 42,
      height: 56,
      textStyle: TextStyle(
        fontSize: 20,
        color: Colors.black,
        fontWeight: FontWeight.bold,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.grey.shade300),
      ),
    );

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 2,
        automaticallyImplyLeading: false,
        title: const Text(
          "Otp Verification",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  "lib/assets/images/otp.jpg",
                  width: 350,
                ),
<<<<<<< HEAD
              ),
              SizedBox(height: 20),
              Center(
                child: Pinput(
                  length: 6,
                  controller: otpController,
                  defaultPinTheme: defaultPinTheme,
                  focusedPinTheme: defaultPinTheme,
                  submittedPinTheme: defaultPinTheme.copyWith(
                    decoration: defaultPinTheme.decoration!.copyWith(
                      color: Colors.blue.shade50,
                    ),
=======
                Text(
                  'Please enter OTP sent to ${widget.phoneNumber}',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
>>>>>>> 03c95de (bug solved)
                  ),
                ),
<<<<<<< HEAD
              ),
              SizedBox(height: 40),
              Obx(() => _otpVerificationController.isLoading.value
                  ? CircularProgressIndicator()
                  : ElevatedButton(
                      onPressed: () async {
                        final enteredOtp = otpController.text.trim();
                        if (enteredOtp.length == 6) {
                          await _otpVerificationController.verifyOtp(
                            mobile: int.parse(widget.phoneNumber),
                            otp: int.parse(enteredOtp),
                          );
                        } else {
                          SnackbarUtil.showError(
                              "Invalid", "Please enter a 6-digit OTP");
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 40, vertical: 12),
                      ),
                      child: const Text('Verify OTP',
                          style: TextStyle(fontSize: 18, color: Colors.white)),
                    )),
              const SizedBox(height: 200),
              Image.asset(
                "lib/assets/images/classic.png",
                width: 70,
              ),
            ],
=======
                SizedBox(height: 20),
                // Text(
                //   'Your OTP is ${widget.otp}',
                //   textAlign: TextAlign.center,
                //   style: TextStyle(
                //     fontSize: 18,
                //     fontWeight: FontWeight.bold,
                //     color: Colors.black,
                //   ),
                // ),
                SizedBox(height: 20),
                Center(
                  child: Pinput(
                    length: 6,
                    controller: otpController,
                    defaultPinTheme: defaultPinTheme,
                    focusedPinTheme: defaultPinTheme,
                    submittedPinTheme: defaultPinTheme.copyWith(
                      decoration: defaultPinTheme.decoration!.copyWith(
                        color: Colors.blue.shade50,
                      ),
                    ),
                    showCursor: true,
                    onCompleted: (value) {},
                  ),
                ),
                SizedBox(height: 40),
                Obx(() => _otpVerificationController.isLoading.value
                    ? CircularProgressIndicator()
                    : ElevatedButton(
                        onPressed: () async {
                          final enteredOtp = otpController.text.trim();
                          if (enteredOtp.length == 6) {
                            await _otpVerificationController.verifyOtp(
                              mobile: int.parse(widget.phoneNumber),
                              otp: int.parse(enteredOtp),
                            );
                          } else {
                            SnackbarUtil.showError(
                                "Invalid", "Please enter a 6-digit OTP");
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 40, vertical: 12),
                        ),
                        child: const Text('Verify OTP',
                            style: TextStyle(fontSize: 18, color: Colors.white)),
                      )),
                const SizedBox(height: 150),
                Image.asset(
                  "lib/assets/images/classic.png",
                  width: 80,
                ),
              ],
            ),
>>>>>>> 03c95de (bug solved)
          ),
        ),
      ),
    );
  }
}

// import 'package:classic_logistics/utils/util.dart';
// import 'package:classic_logistics/viewmodeles/driver_viewmodels/otp_verification_controller.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:pinput/pinput.dart';

// class DriverOtpVerificationScreen extends StatefulWidget {
//   final String phoneNumber;

//   DriverOtpVerificationScreen({required this.phoneNumber});

//   @override
//   _DriverOtpVerificationScreenState createState() => _DriverOtpVerificationScreenState();
// }

// class _DriverOtpVerificationScreenState extends State<DriverOtpVerificationScreen> {
//   final TextEditingController otpController = TextEditingController();
//   final OtpVerificationController _otpController = Get.put(OtpVerificationController());

//   @override
//   Widget build(BuildContext context) {
//     final pinTheme = PinTheme(
//       width: 42,
//       height: 56,
//       textStyle: const TextStyle(fontSize: 20, color: Colors.black, fontWeight: FontWeight.bold),
//       decoration: BoxDecoration(borderRadius: BorderRadius.circular(10), border: Border.all(color: Colors.grey.shade300)),
//     );

//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: AppBar(
//         backgroundColor: Colors.white,
//         elevation: 2,
//         leading: IconButton(icon: const Icon(Icons.arrow_back, color: Colors.black), onPressed: () => Get.back()),
//         title: const Text("OTP Verification", style: TextStyle(color: Colors.black, fontWeight: FontWeight.w600)),
//         centerTitle: true,
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
//           Image.asset("lib/assets/images/otp.jpg", width: 280),
//           const SizedBox(height: 20),
//           Text(
//             'OTP sent to +91 ${widget.phoneNumber}',
//             textAlign: TextAlign.center,
//             style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//           ),
//           const SizedBox(height: 20),
//           const Text(
//             'Please enter the 6‑digit OTP received via SMS',
//             textAlign: TextAlign.center,
//             style: TextStyle(fontSize: 16),
//           ),
//           const SizedBox(height: 20),
//           Pinput(
//             length: 6,
//             controller: otpController,
//             defaultPinTheme: pinTheme,
//             focusedPinTheme: pinTheme,
//             submittedPinTheme: pinTheme.copyWith(decoration: pinTheme.decoration!.copyWith(color: Colors.blue.shade50)),
//             showCursor: true,
//           ),
//           const SizedBox(height: 30),
//           Obx(() => _otpController.isLoading.value
//               ? const CircularProgressIndicator()
//               : ElevatedButton(
//                   onPressed: () async {
//                     final entered = otpController.text.trim();
//                     if (entered.length == 6) {
//                       await _otpController.verifyOtp(
//                         mobile: int.parse(widget.phoneNumber),
//                         otp: int.parse(entered),
//                       );
//                     } else {
//                       SnackbarUtil.showError("Invalid", "Please enter a 6‑digit OTP");
//                     }
//                   },
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Colors.blue,
//                     padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 12),
//                   ),
//                   child: const Text('Verify OTP', style: TextStyle(fontSize: 18, color: Colors.white)),
//                 )),
//         ]),
//       ),
//     );
//   }
// }
