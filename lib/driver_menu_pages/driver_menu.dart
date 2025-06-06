// import 'package:classic_logistics/constants/app_colors.dart';
// import 'package:classic_logistics/driver_viewmodels/profile_controller.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'HRMSmodule.dart';
// import 'advancepayment.dart';
// import 'm-parivahan.dart';

// class Menupage extends StatefulWidget {
//   const Menupage({super.key});

//   @override
//   State<Menupage> createState() => _MenupageState();
// }

// class _MenupageState extends State<Menupage> {
//   final ProfileController _controller = Get.put(ProfileController());

//   @override
//   Widget build(BuildContext context) {
//     return Drawer(
//       child: Column(
//         children: [
//           Obx(() {
//             final profile = _controller.profileData.value;
//             return UserAccountsDrawerHeader(
//               decoration: BoxDecoration(color: AppColors.appbarcolor),
//               currentAccountPicture: CircleAvatar(
//                 backgroundImage:
//                     profile?.image != null && profile!.image.isNotEmpty
//                         ? NetworkImage(
//                             'https://classictrans.in/storage/${profile.image}')
//                         : null,
//                 child: (profile?.image == null || profile!.image.isEmpty)
//                     ? Icon(Icons.person, size: 40)
//                     : null,
//               ),
//               accountName: Text(
//                 profile?.name ?? 'Logistics',
//                 style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
//               ),
//               accountEmail: Text(
//                 profile?.email ?? '',
//                 style: TextStyle(fontSize: 14),
//               ),
//             );
//           }),

//           // MENU OPTIONS
//           Expanded(
//             child: ListView(
//               children: [
//                 _menuItem(
//                   title: 'Advance Payment (अग्रिम भुगतान)',
//                   icon: Icons.payment,
//                   onTap: () => Get.to(() => AdvancedPaymentAppealPage()),
//                 ),
//                 _menuItem(
//                   title: 'Check M-Parivahan (चेक परिवहन)',
//                   icon: Icons.search,
//                   onTap: () => Get.to(() => MParivahanScreen()),
//                 ),
//                 _menuItem(
//                   title: 'HRMS Module (एचआरएमएस मॉड्यूल)',
//                   icon: Icons.account_tree,
//                   onTap: () => Get.to(() => HrmsModuleScreen()),
//                 ),
//               ],
//             ),
//           ),

//           // LOGOUT
//           Padding(
//             padding: const EdgeInsets.only(bottom: 20),
//             child: ListTile(
//               leading: Icon(Icons.logout, color: Colors.redAccent),
//               title: Text('Logout (लॉग आउट)',
//                   style: TextStyle(color: Colors.redAccent)),
//               onTap: () => _controller.logout(),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _menuItem({
//     required String title,
//     required IconData icon,
//     required VoidCallback onTap,
//   }) {
//     return Card(
//       child: ListTile(
//         leading: Icon(icon, color: AppColors.appbarcolor),
//         title: Text(title, style: TextStyle(fontSize: 15)),
//         onTap: onTap,
//       ),
//     );
//   }
// }
