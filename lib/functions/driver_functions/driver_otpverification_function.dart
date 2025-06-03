// import 'dart:convert';
// import 'package:classic_logistics/constants/api_constants.dart';
// import 'package:http/http.dart' as http;
// import 'package:get/get.dart';
// import 'package:classic_logistics/views/driver_dashboard/driver_dashboard_screen.dart';

// Future<void> verifyOtp(String otp, String phoneNumber) async {
//   final url = Uri.parse(ApiConstants.driververifyotpUrl);

//   try {
//     final response = await http.post(
//       url,
//       headers: {"Content-Type": "application/json"},
//       body: jsonEncode({
//         "phone": phoneNumber,
//         "otp": otp,
//       }),
//     );

//     if (response.statusCode == 200) {
//       final data = jsonDecode(response.body);

//       final token = data['token'];
//       final user = data['user'];

//       Get.offAll(() => DriverDashboardScreen());
//     } else {
//       final error = jsonDecode(response.body);
//       Get.snackbar("Error", error['message'] ?? "Invalid OTP");
//     }
//   } catch (e) {
//     Get.snackbar("Error", "Something went wrong: $e");
//   }
// }
