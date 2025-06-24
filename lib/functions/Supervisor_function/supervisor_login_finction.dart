// import 'dart:convert';
// import 'package:classic_logistics/constants/api_constants.dart';
// import 'package:http/http.dart' as http;

// Future<Map<String, dynamic>?> supervisorloginWithMobile(String mobileNumber) async {
//   final url = Uri.parse(ApiConstants.supervisorloginUrl);

//   try {
//     final response = await http.post(
//       url,
//       headers: {'Content-Type': 'application/json'},
//       body: jsonEncode({'mobile': mobileNumber}),
//     );

//     if (response.statusCode == 200) {
//       final data = jsonDecode(response.body);
//       if (data['status'] == true) {
//         return data;
//       }
//     }
//     return null;
//   } catch (e) {
//     print('Login Error: $e');
//     return null;
//   }
// }

import 'dart:convert';
import 'package:classic_logistics/constants/api_constants.dart';
import 'package:classic_logistics/constants/app_keys.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

Future<Map<String, dynamic>?> supervisorLoginWithMobile(String mobile) async {
  final url = Uri.parse(ApiConstants.supervisorsendotpUrl);

  try {
    final response = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'mobile': mobile}),
    );

    final data = jsonDecode(response.body);

    if (response.statusCode == 200 && data['status'] == true) {
      final token = data['data']['token'];

      if (token != null && token is String) {
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString(AppKeys.token, token);
        await prefs.setString('user_role', 'employee');
      } else {
        print("⚠️ Token is missing or not a string");
      }

      return data;
    } else {
      print("Login failed: ${data['message']}");
      return null;
    }
  } catch (e) {
    print("Login error: $e");
    return null;
  }
}
