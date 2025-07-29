// import 'package:flutter/material.dart';
// import 'package:lucide_icons_flutter/lucide_icons.dart';

// import 'attendence.dart';

// class HrmsModuleScreen extends StatelessWidget {
//   const HrmsModuleScreen({Key? key}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         iconTheme: IconThemeData(color: Colors.white),
//         backgroundColor: Color.fromRGBO(45, 60, 99, 1),
//         title: const Text('HRMS Modules (एचआरएमएस मॉड्यूल)',  style: TextStyle(color: Colors.white),
//         ),
//         centerTitle: true,
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: GridView.builder(
//           gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//             crossAxisCount: 2,
//             crossAxisSpacing: 16,
//             mainAxisSpacing: 16,
//           ),
//           itemCount: hrmsModules.length,
//           itemBuilder: (context, index) {
//             final module = hrmsModules[index];
//             return Card(
//               elevation: 4,
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(12),
//               ),
//               child: InkWell(
//                 borderRadius: BorderRadius.circular(12),
//                 onTap: () {
//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(
//                       builder: (context) => module['screen'],
//                     ),
//                   );
//                 },
//                 child: Column(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     Icon(module["icon"], size: 40, color: Colors.blue),
//                     const SizedBox(height: 12),
//                     Text(
//                       module["name"],
//                       textAlign: TextAlign.center,
//                       style: const TextStyle(
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             );
//           },
//         ),
//       ),
//     );
//   }
// }

// class SalarySlipScreen extends StatelessWidget {
//   const SalarySlipScreen({Key? key}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Salary Slip'),
//       ),
//       body: Center(
//         child: const Text(
//           'Salary slip details will be displayed here.',
//           style: TextStyle(fontSize: 18),
//         ),
//       ),
//     );
//   }
// }

// class ImportantPointsScreen extends StatelessWidget {
//   const ImportantPointsScreen({Key? key}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Important Points'),
//       ),
//       body: Center(
//         child: const Text(
//           'Important HR-related points will be displayed here.',
//           style: TextStyle(fontSize: 18),
//         ),
//       ),
//     );
//   }
// }

// final List<Map<String, dynamic>> hrmsModules = [
//   {"name": "Attendance", "icon": LucideIcons.clock, "screen": CurrentLocationPage()},
//   {"name": "Salary Slip", "icon": LucideIcons.dollarSign, "screen": const SalarySlipScreen()},
//   {"name": "Important Points", "icon": LucideIcons.info, "screen": const ImportantPointsScreen()},
// ];
