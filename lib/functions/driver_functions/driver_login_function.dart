// import 'dart:convert';
// import 'package:classic_logistics/constants/api_constants.dart';
// import 'package:http/http.dart' as http;

// Future<String?>loginWithMobile(String mobileNumber) async {
//   final url = Uri.parse(ApiConstants.driversendotpUrl);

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
//             final otp = data['data']?['otp'];
// // Adjust this if your backend wraps it differently
//       return otp?.toString();
//       // await saveAuthToken(token);
//       // You can access things like:
//       // String otp = data['otp'];
//       // String token = data['token'];
//     } else {
//       print('Login failed: ${response.statusCode}');
//       print('Error: ${response.body}');
//       return null;
//     }
//   } catch (e) {
//     print('Error occurred: $e');
//        return null;
//   }
// }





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
