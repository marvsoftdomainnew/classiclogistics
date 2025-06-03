// import 'dart:convert';
// import 'package:classic_logistics/constants/api_constants.dart';
// import 'package:http/http.dart' as http;

// class UserProfile {
//   final String name;
//   final String email;
//   final String phone;

//   UserProfile({
//     required this.name,
//     required this.email,
//     required this.phone,
//   });

//   factory UserProfile.fromJson(Map<String, dynamic> json) {
//     return UserProfile(
//       name: json['name'],
//       email: json['email'],
//       phone: json['phone'],
//     );
//   }
// }

// Future<UserProfile?> fetchUserProfile(String userId, String token) async {
//   final url = Uri.parse(ApiConstants.driverprofileUrl); // Replace with your actual endpoint

//   final response = await http.get(
//     url,
//     headers: {
//       'Authorization': 'Bearer $token',
//       'Accept': 'application/json',
//     },
//   );

//   if (response.statusCode == 200) {
//     final jsonBody = json.decode(response.body);
//     return UserProfile.fromJson(jsonBody['data']); // Adjust depending on your API response
//   } else {
//     print('Failed to load profile. Status code: ${response.statusCode}');
//     return null;
//   }
// }
