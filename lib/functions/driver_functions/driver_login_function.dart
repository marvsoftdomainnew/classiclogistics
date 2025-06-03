import 'dart:convert';
import 'package:classic_logistics/constants/api_constants.dart';
import 'package:http/http.dart' as http;

Future<String?>loginWithMobile(String mobileNumber) async {
  final url = Uri.parse(ApiConstants.driversendotpUrl);

  try {
    final response = await http.post(
      url,
      headers: {
        'Content-Type': 'application/json',
      },
      body: jsonEncode({
        'mobile': mobileNumber,
      }),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      print('Login success: $data');
            final otp = data['data']?['otp'];
// Adjust this if your backend wraps it differently
      return otp?.toString();
      // await saveAuthToken(token);
      // You can access things like:
      // String otp = data['otp'];
      // String token = data['token'];
    } else {
      print('Login failed: ${response.statusCode}');
      print('Error: ${response.body}');
      return null;
    }
  } catch (e) {
    print('Error occurred: $e');
       return null;
  }
}

// import 'dart:convert';
// import 'package:classic_logistics/constants/api_constants.dart';
// import 'package:http/http.dart' as http';
// import 'package:shared_preferences/shared_preferences.dart';

// Future<void> saveAuthToken(String token) async {
//   final prefs = await SharedPreferences.getInstance();
//   await prefs.setString('authToken', token);
// }

// Future<void> loginWithMobile(String mobileNumber) async {
//   final url = Uri.parse(ApiConstants.driverloginUrl);

//   try {
//     final response = await http.post(
//       url,
//       headers: {
//         'Content-Type': 'application/json',
//       },
//       body: jsonEncode({
//         'mobile': mobileNumber,
//       }),
//     );

//     if (response.statusCode == 200) {
//       final data = jsonDecode(response.body);
//       print('Login success: $data');

//       // ✅ Extract token from API response
//       final token = data['token']; // Adjust key if your API uses a different name

//       if (token != null) {
//         await saveAuthToken(token);
//         print('Token saved successfully');
//       } else {
//         print('No token found in response');
//       }

//       // Optionally: navigate to OTP screen or save OTP
//       // final otp = data['otp'];
//     } else {
//       print('Login failed: ${response.statusCode}');
//       print('Error: ${response.body}');
//     }
//   } catch (e) {
//     print('Error occurred: $e');
//   }
// }
