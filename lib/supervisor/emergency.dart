// import 'package:classic_logistics/constants/app_colors.dart';
// import 'package:flutter/material.dart';

// class EmergencyTripPage extends StatefulWidget {
//   @override
//   _EmergencyTripPageState createState() => _EmergencyTripPageState();
// }

// class _EmergencyTripPageState extends State<EmergencyTripPage> {
//   final TextEditingController vehicleNumberController = TextEditingController();
//   final TextEditingController startLocationController = TextEditingController();
//   final TextEditingController endLocationController = TextEditingController();

//   void _submitEmergencyTrip() {
//     if (vehicleNumberController.text.isNotEmpty &&
//         startLocationController.text.isNotEmpty &&
//         endLocationController.text.isNotEmpty) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text("Emergency Trip Submitted Successfully!")),
//       );
//       // API Call or Save trip logic here

//       vehicleNumberController.clear();
//       startLocationController.clear();
//       endLocationController.clear();
//     } else {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text("Please fill all details!")),
//       );
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         iconTheme: IconThemeData(color: Colors.white),
//         title:
//             Text("Emergency Trip Entry", style: TextStyle(color: Colors.white)),
//         backgroundColor: AppColors.alertRed,
//       ),
//       body: Padding(
//         padding: EdgeInsets.all(16.0),
//         child: Column(
//           children: [
//             Padding(
//               padding: EdgeInsets.only(bottom: 25.0, top: 10),
//               child: TextField(
//                 controller: vehicleNumberController,
//                 decoration: InputDecoration(
//                     labelText: "Vehicle Number",
//                     hintText: "XX88 XY8888", 
//                     floatingLabelBehavior: FloatingLabelBehavior.always,
//                     border: OutlineInputBorder()),
//               ),
//             ),
//             Padding(
//               padding: EdgeInsets.only(bottom: 25.0),
//               child: TextField(
//                 controller: startLocationController,
//                 decoration: InputDecoration(
//                     labelText: "Start Location",
//                      hintText: "XYZ City", 
//                     floatingLabelBehavior: FloatingLabelBehavior.always,
//                     border: OutlineInputBorder(
//                         // borderRadius: BorderRadius.circular(12)
//                         )),
//               ),
//             ),
//             // SizedBox(height: 10),
//             Padding(
//               padding: EdgeInsets.only(bottom: 10.0),
//               child: TextField(
//                 controller: endLocationController,
//                 decoration: InputDecoration(
//                     labelText: "End Location",
//                      hintText: "ABC City", 
//                     floatingLabelBehavior: FloatingLabelBehavior.always,
//                     border: OutlineInputBorder(
//                         // borderRadius: BorderRadius.circular(12)
//                         )),
//               ),
//             ),
//             SizedBox(height: 20),
//             ElevatedButton(
//               onPressed: _submitEmergencyTrip,
//               style:
//                   ElevatedButton.styleFrom(backgroundColor: AppColors.alertRed),
//               child: Text(
//                 "Submit Emergency Trip",
//                 style: TextStyle(color: Colors.white),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
