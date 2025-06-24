// import 'package:classic_logistics/driver_viewmodels/app_version_controller.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import '../widget/custom_app_bar.dart';

// class AppVersionPage extends StatelessWidget {
//   final AppVersionController controller = Get.put(AppVersionController());

//   @override
//   Widget build(BuildContext context) {
//     final screenWidth = MediaQuery.of(context).size.width;

//     return Scaffold(
//       appBar: CustomAppBar(title: 'App Version'),
//       body: Center(
//         child: Obx(() => Column(
//               mainAxisSize: MainAxisSize.min,
//               crossAxisAlignment: CrossAxisAlignment.center,
//               children: [
//                 ClipRRect(
//                   borderRadius: BorderRadius.circular(screenWidth * 0.2),
//                   child: Image.asset(
//                     'lib/assets/images/ver_logo.png',
//                     fit: BoxFit.contain,
//                     width: screenWidth * 0.4,
//                   ),
//                 ),
//                 SizedBox(height: 16),
//                 Text(
//                   "App Version",
//                   style: TextStyle(
//                     fontSize: 20,
//                     fontWeight: FontWeight.bold,
//                     color: Colors.black87,
//                   ),
//                 ),
//                 SizedBox(height: 8),
//                 Text(
//                   controller.version.value.isEmpty
//                       ? 'Loading...'
//                       : controller.version.value,
//                   style: TextStyle(
//                     fontSize: 16,
//                     color: Colors.grey[700],
//                   ),
//                 ),
//                 SizedBox(height: 24),
//                 Text(
//                   "You are using the latest version.",
//                   style: TextStyle(
//                     fontSize: 14,
//                     color: Colors.green,
//                   ),
//                 ),
//               ],
//             )),
//       ),
//     );
//   }
// }
