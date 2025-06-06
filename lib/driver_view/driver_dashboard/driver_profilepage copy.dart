// import 'package:classic_logistics/constants/api_constants.dart';
// import 'package:classic_logistics/driver_viewmodels/profile_controller.dart';
// import 'package:classic_logistics/roots/app_routes.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:get/get_core/src/get_main.dart';
// import '../../widget/custom_app_bar.dart';

// class ProfilePage extends StatefulWidget {
//   @override
//   _ProfilePageState createState() => _ProfilePageState();
// }

// class _ProfilePageState extends State<ProfilePage> {
//   final ProfileController _controller = Get.put(ProfileController());
//   @override
//   void initState() {
//     super.initState();
//     _controller.fetchProfile();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: CustomAppBar(
//         title: '  Profile\n(प्रोफ़ाइल)',
//         // leading: Icon(Icons.arrow_back),
//       ),
//       body: SingleChildScrollView(
//         child: Column(
//           children: [
//             // Profile Header
//             Obx(() {
//               final profile = _controller.profileData.value;
//               if (profile == null) {
//                 return Center(child: Text('Loading profile...'));
//               }
//               print(
//                   'Profile image URL: ${ApiConstants.baseUrl}/${profile.image}');
//               return Container(
//                 padding: EdgeInsets.all(16),
//                 decoration: BoxDecoration(
//                   borderRadius: BorderRadius.vertical(
//                     bottom: Radius.circular(20),
//                   ),
//                 ),
//                 child: Row(
//                   children: [
//                     CircleAvatar(
//                       radius: 50,
//                       backgroundImage: profile.image.isNotEmpty
//                           ? NetworkImage(
//                               'https://classictrans.in/storage/${profile.image}')
//                           : null,
//                       child: profile.image.isEmpty
//                           ? Icon(Icons.person, size: 40)
//                           : null,
//                     ),
//                     SizedBox(width: 16),
//                     Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text(
//                           profile.name,
//                           style: TextStyle(
//                             fontSize: 20,
//                             fontWeight: FontWeight.bold,
//                             color: Colors.black,
//                           ),
//                         ),
//                         SizedBox(height: 5),
//                         Text(
//                           profile.email,
//                           style: TextStyle(color: Colors.black),
//                         ),
//                         SizedBox(height: 5),
//                         Text(
//                           '+91 ${profile.mobile}',
//                           style: TextStyle(color: Colors.black),
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               );
//             }),
//             // Profile Options
//             SizedBox(height: 20),
//             Column(
//               children: [
//                 Column(
//                   children: [
//                     _buildProfileOption(
//                       icon: Icons.edit,
//                       title: 'Edit Profile (प्रोफ़ाइल)',
//                       subtitle: 'Change your name, email, or phone number',
//                       onTap: () {
//                         final profile = _controller.profileData.value;
//                         if (profile != null) {
//                           Get.toNamed(AppRoutes.drivereditprofile, arguments: {
//                             'name': profile.name,
//                             'email': profile.email,
//                             'phone': profile.mobile,
//                           });
//                         } else {
//                           Get.snackbar('Error', 'Profile not loaded yet');
//                         }
//                       },
//                     ),
//                     // _buildProfileOption(
//                     //   icon: Icons.account_balance,
//                     //   title: 'Back Account',
//                     //   subtitle: 'Manage notifications and preferences',
//                     //   onTap: () {
//                     //     Get.toNamed(AppRoutes.driveraccount);
//                     //   },
//                     // ),
//                     _buildProfileOption(
//                       icon: Icons.privacy_tip,
//                       title: 'Privacy Policy',
//                       subtitle: 'Manage notifications and preferences',
//                       onTap: () {
//                         Get.toNamed(AppRoutes.privacypolicy, arguments: {
//                           'url': 'https://classictrans.in/privacy-policy',
//                         });
//                       },
//                     ),
//                   ],
//                 ),
//                 Center(
//                   child: Padding(
//                     padding: const EdgeInsets.symmetric(horizontal: 80),
//                     child: ElevatedButton(
//                       onPressed: () {
//                         showLogoutConfirmation(context);
//                       },
//                       style: ElevatedButton.styleFrom(
//                           backgroundColor: Colors.red,
//                           padding: EdgeInsets.symmetric(vertical: 15)),
//                       child: Row(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           Icon(
//                             Icons.logout,
//                             color: Colors.white,
//                           ),
//                           SizedBox(width: 10),
//                           Text(
//                             'Logout',
//                             style: TextStyle(color: Colors.white),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//             // _buildProfileOption(
//             //   icon: Icons.feedback,
//             //   title: 'Feedback (प्रतिक्रिया)',
//             //   subtitle: 'Tell us about your experience',
//             //   onTap: () {
//             //     Get.toNamed(AppRoutes.driverfeedback);
//             //   },
//             // ),

//             // _buildProfileOption(
//             //   icon: Icons.mobile_friendly,
//             //   title: 'About App',
//             //   subtitle: 'Manage notifications and preferences',
//             //   onTap: () {
//             //     Get.toNamed(AppRoutes.appversion);
//             //   },
//             // ),
//             // _buildProfileOption(
//             //   icon: Icons.help,
//             //   title: 'Help Center (सहायता केंद्र)',
//             //   subtitle: 'Get support or view our privacy policy',
//             //   onTap: () {
//             //     Get.toNamed(AppRoutes.helpandsupport);
//             //   },
//             // ),
//             // Logout Button
//             // SizedBox(height: 20),
//           ],
//         ),
//       ),
//     );
//   }

//   // Build a single profile option
//   Widget _buildProfileOption({
//     required IconData icon,
//     required String title,
//     required String subtitle,
//     required VoidCallback onTap,
//   }) {
//     return ListTile(
//       leading: CircleAvatar(
//         backgroundColor: Colors.blueAccent.withOpacity(0.2),
//         child: Icon(
//           icon,
//           color: Color.fromRGBO(45, 60, 99, 2),
//         ),
//       ),
//       title: Text(title, style: TextStyle(fontWeight: FontWeight.bold)),
//       subtitle: Text(subtitle),
//       onTap: onTap,
//     );
//   }

//   // Show logout confirmation dialog
//   void showLogoutConfirmation(BuildContext context) {
//     showDialog(
//       context: context,
//       builder: (context) {
//         return AlertDialog(
//           title: Text('Logout'),
//           content: Text('Are you sure you want to logout?'),
//           actions: [
//             TextButton(
//               onPressed: () {
//                 Navigator.pop(context);
//               },
//               child: Text('Cancel'),
//             ),
//             ElevatedButton(
//               onPressed: () {
//                 Navigator.of(context).pop();
//                 _controller.logout();
//                 // Go to WelcomePage
//               },
//               style:
//                   ElevatedButton.styleFrom(backgroundColor: Colors.redAccent),
//               child: Text(
//                 'Logout',
//                 style: TextStyle(color: Colors.white),
//               ),
//             ),
//           ],
//         );
//       },
//     );
//   }
// }
