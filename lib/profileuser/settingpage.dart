// import 'package:flutter/material.dart';

// class SettingsPage extends StatefulWidget {
//   @override
//   _SettingsPageState createState() => _SettingsPageState();
// }

// class _SettingsPageState extends State<SettingsPage> {
//   bool _notificationsEnabled = true;
//   bool _darkModenabled = false;

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         iconTheme: IconThemeData(color: Colors.white),
//         title: Text(
//           "Settings",
//           style: TextStyle(color: Colors.white),
//         ),
//         backgroundColor: Color.fromRGBO(45, 60, 99, 2),
//       ),
//       body: ListView(
//         children: [
//           // User Profile Section
//           ListTile(
//             leading: CircleAvatar(
//               backgroundColor: Color.fromRGBO(45, 60, 99, 2),
//               child: Icon(Icons.person, color: Colors.white),
//             ),
//             title: Text("adarsh"),
//             subtitle: Text("+91 9876543210"),
//             trailing: Icon(Icons.edit),
//             onTap: () {
//               // Navigate to Edit Profile Page
//             },
//           ),
//           Divider(
//             endIndent: 20,
//             indent: 20,
//           ),

//           // App Preferences Section
//           Padding(
//             padding: const EdgeInsets.all(16.0),
//             child: Text(
//               "App Preferences",
//               style: TextStyle(
//                 fontSize: 18,
//                 fontWeight: FontWeight.bold,
//                 color: Colors.black54,
//               ),
//             ),
//           ),
//           SwitchListTile(
//             title: Text("Enable Notifications"),
//             value: _notificationsEnabled,
//             onChanged: (value) {
//               setState(() {
//                 _notificationsEnabled = value;
//               });
//             },
//             secondary: Icon(Icons.notifications),
//           ),
//           // SwitchListTile(
//           //   title: Text("Dark Mode"),
//           //   value: _darkModeEnabled,
//           //   onChanged: (value) {
//           //     setState(() {
//           //       _darkModeEnabled = value;
//           //     });
//           //   },
//           //   secondary: Icon(Icons.nightlight_round),
//           // ),

//           // General Settings Section
//           Padding(
//             padding: const EdgeInsets.all(16.0),
//             child: Text(
//               "General",
//               style: TextStyle(
//                 fontSize: 18,
//                 fontWeight: FontWeight.bold,
//                 color: Colors.black54,
//               ),
//             ),
//           ),
//           // ListTile(
//           //   leading: Icon(Icons.language),
//           //   title: Text("Language"),
//           //   trailing: Icon(Icons.arrow_forward_ios),
//           //   onTap: () {
//           //     // Navigate to Language Selection Page
//           //   },
//           // ),
//           ListTile(
//             leading: Icon(Icons.privacy_tip),
//             title: Text("Privacy Policy"),
//             trailing: Icon(Icons.arrow_forward_ios),
//             onTap: () {
//               // Navigate to Privacy Policy Page
//             },
//           ),
//           ListTile(
//             leading: Icon(Icons.info),
//             title: Text("App Version"),
//             subtitle: Text("v1.0.0"),
//           ),

//           // Logout Button
//           // Padding(
//           //   padding: const EdgeInsets.all(16.0),
//           //   child: ElevatedButton(
//           //     style: ElevatedButton.styleFrom(
//           //       backgroundColor: Colors.red,
//           //       padding: EdgeInsets.symmetric(vertical: 16),
//           //     ),
//           //     onPressed: () {
//           //       // Handle Logout Logic
//           //       showDialog(
//           //         context: context,
//           //         builder: (context) => AlertDialog(
//           //           title: Text("Logout"),
//           //           content: Text("Are you sure you want to logout?"),
//           //           actions: [
//           //             TextButton(
//           //               onPressed: () {
//           //                 Navigator.of(context).pop();
//           //               },
//           //               child: Text("Cancel"),
//           //             ),
//           //             TextButton(
//           //               onPressed: () {
//           //                 Navigator.of(context).pop();
//           //                 // Perform Logout Action
//           //               },
//           //               child: Text("Logout"),
//           //             ),
//           //           ],
//           //         ),
//           //       );
//           //     },
//           //     child: Text(
//           //       "Logout",
//           //       style: TextStyle(fontSize: 16, color: Colors.white),
//           //     ),
//           //   ),
//           // ),
//         ],
//       ),
//     );
//   }
// }
