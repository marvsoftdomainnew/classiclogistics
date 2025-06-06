// import 'package:flutter/material.dart';

// class ManageSettingsPage extends StatefulWidget {
//   @override
//   _ManageSettingsPageState createState() => _ManageSettingsPageState();
// }

// class _ManageSettingsPageState extends State<ManageSettingsPage> {
//   bool notificationsEnabled = true;
//   String selectedLanguage = "English";

//   final TextEditingController nameController = TextEditingController();
//   final TextEditingController emailController = TextEditingController();
//   final TextEditingController phoneController = TextEditingController();
//   final TextEditingController passwordController = TextEditingController();

//   void _saveSettings() {
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(content: Text("Settings Saved Successfully")),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         iconTheme: IconThemeData(color: Colors.white),
//         title: Text("Manage Settings", style: TextStyle(color: Colors.white)),
//         backgroundColor: Colors.blue,
//       ),
//       body: SingleChildScrollView(
//         padding: EdgeInsets.all(16.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             _buildSectionTitle("Profile Settings"),
//             _buildTextField(
//               "Name",
//               Icons.person,
//               nameController,
//               hint: "John Doe",
//             ),
//             _buildTextField(
//                 "Email Address",
//                 hint: "johndoe@gmail.com",
//                 Icons.email,
//                 emailController),
//             _buildTextField("Phone Number", Icons.phone, phoneController,
//                 hint: "+91 1234567890", isPhone: true),

//             _buildSectionTitle("Security"),
//             _buildPasswordField(
//                 "Change Password", Icons.lock, passwordController),

//             // _buildSectionTitle("Preferences"),
//             // _buildSwitchTile("Enable Notifications", Icons.notifications, notificationsEnabled, (value) {
//             //   setState(() {
//             //     notificationsEnabled = value;
//             //   });
//             // }),
//             // _buildDropdownTile("Select Language", Icons.language, selectedLanguage, ["English", "Spanish", "French"], (value) {
//             //   setState(() {
//             //     selectedLanguage = value!;
//             //   });
//             // }),

//             SizedBox(height: 20),
//             Center(
//               child: ElevatedButton(
//                 onPressed: _saveSettings,
//                 style: ElevatedButton.styleFrom(
//                   padding: EdgeInsets.symmetric(horizontal: 40, vertical: 12),
//                   backgroundColor: Colors.blue,
//                 ),
//                 child: Text("Save Settings",
//                     style: TextStyle(fontSize: 16, color: Colors.white)),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   /// Section Title Widget
//   Widget _buildSectionTitle(String title) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 8.0),
//       child: Text(
//         title,
//         style: TextStyle(
//             fontSize: 16,
//             fontWeight: FontWeight.bold,
//             color: Colors.blueAccent),
//       ),
//     );
//   }

//   /// Generic TextField Widget
//   Widget _buildTextField(
//     String label,
//     IconData icon,
//     // TextEditingController controller, {bool isPhone = false}
//     TextEditingController controller, {
//     bool isPhone = false,
//     String? hint,
//   }) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 8.0),
//       child: TextField(
//         controller: controller,
//         keyboardType: isPhone ? TextInputType.phone : TextInputType.text,
//         decoration: InputDecoration(
//           labelText: label,
//           hintText: hint,
//           floatingLabelBehavior: FloatingLabelBehavior.always,
//           border: OutlineInputBorder(),
//           prefixIcon: Icon(icon, color: Colors.blue),
//         ),
//       ),
//     );
//   }

//   /// Password Field with Visibility Toggle
//   Widget _buildPasswordField(
//       String label, IconData icon, TextEditingController controller) {
//     bool _isPasswordVisible = false;
//     return StatefulBuilder(
//       builder: (context, setState) {
//         return Padding(
//           padding: const EdgeInsets.symmetric(vertical: 8.0),
//           child: TextField(
//             controller: controller,
//             obscureText: !_isPasswordVisible,
//             decoration: InputDecoration(
//               labelText: label,
//               border: OutlineInputBorder(),
//               prefixIcon: Icon(icon, color: Colors.blue),
//               suffixIcon: IconButton(
//                 icon: Icon(
//                   _isPasswordVisible ? Icons.visibility : Icons.visibility_off,
//                   color: Colors.grey,
//                 ),
//                 onPressed: () {
//                   setState(() {
//                     _isPasswordVisible = !_isPasswordVisible;
//                   });
//                 },
//               ),
//             ),
//           ),
//         );
//       },
//     );
//   }

//   /// Switch Tile for Toggles
//   Widget _buildSwitchTile(
//       String title, IconData icon, bool value, Function(bool) onChanged) {
//     return ListTile(
//       leading: Icon(icon, color: Colors.blue),
//       title: Text(title),
//       trailing: Switch(value: value, onChanged: onChanged),
//     );
//   }

//   /// Dropdown Tile for Selection Options
//   // Widget _buildDropdownTile(String title, IconData icon, String selectedValue, List<String> options, Function(String?) onChanged) {
//   //   return ListTile(
//   //     leading: Icon(icon, color: Colors.blue),
//   //     title: Text(title),
//   //     trailing: DropdownButton<String>(
//   //       value: selectedValue,
//   //       onChanged: onChanged,
//   //       items: options.map((String value) {
//   //         return DropdownMenuItem<String>(
//   //           value: value,
//   //           child: Text(value),
//   //         );
//   //       }).toList(),
//   //     ),
//   //   );
//   // }
// }
