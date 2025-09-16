import 'dart:convert';
import 'package:classic_logistics/constants/api_constants.dart';
import 'package:http/http.dart' as http;

Future<bool> loginWithMobile(String mobileNumber) async {
  final url = Uri.parse(ApiConstants.driversendotpUrl);

  try {
    final response = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'mobile': mobileNumber}),
    );

    final data = jsonDecode(response.body);
    print('Login response: $data');

    return response.statusCode == 200 && data['status'] == true;
  } catch (e) {
    print('Error sending OTP: $e');
    return false;
  }
}
