// import 'package:flutter/material.dart';
// import 'package:url_launcher/url_launcher.dart';



// class MParivahanScreen extends StatelessWidget {
//   final String websiteUrl = "https://www.carinfo.app/rto-vehicle-registration-detail"; // Replace with your website URL

//   Future<void> _launchUrl() async {
//     final Uri url = Uri.parse(websiteUrl);

//     if (!await launchUrl(url)) {
//       throw Exception("Could not launch $websiteUrl");
//     }
//   }


//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         iconTheme: IconThemeData(
//             color: Colors.white
//         ),
//         title: Text('M-Parivahan',style: TextStyle(color: Colors.white),),
//         centerTitle: true,
//         backgroundColor: Color.fromRGBO(45, 60, 99,2),
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // Search Bar
//             // TextField(
//             //   decoration: InputDecoration(
//             //     hintText: 'Enter Vehicle Number',
//             //     border: OutlineInputBorder(),
//             //     prefixIcon: Icon(Icons.search),
//             //   ),
//             // ),
//             // SizedBox(height: 20),
//             // Vehicle Information Section
//             Card(
//               elevation: 4,
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(10),
//               ),
//               child: Padding(
//                 padding: const EdgeInsets.all(16.0),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       'Vehicle Information',
//                       style: TextStyle(
//                         fontSize: 18,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                     SizedBox(height: 10),
//                     ListTile(
//                       leading: Icon(Icons.directions_car, color: Colors.teal),
//                       title: Text('Owner Name'),
//                       subtitle: Text('John Doe'),
//                     ),
//                     ListTile(
//                       leading: Icon(Icons.category, color: Colors.teal),
//                       title: Text('Vehicle Type'),
//                       subtitle: Text('Four Wheeler'),
//                     ),
//                     ListTile(
//                       leading: Icon(Icons.calendar_today, color: Colors.teal),
//                       title: Text('Registration Date'),
//                       subtitle: Text('01-Jan-2020'),
//                     ),
//                     ListTile(
//                       leading: Icon(Icons.security, color: Colors.teal),
//                       title: Text('Insurance Expiry'),
//                       subtitle: Text('01-Jan-2025'),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//             SizedBox(height: 20),
//             // Tabs or Navigation for Additional Info
//             Expanded(
//               child: DefaultTabController(
//                 length: 3,
//                 child: Column(
//                   children: [
//                     TabBar(
//                       labelColor: Colors.teal,
//                       unselectedLabelColor: Colors.grey,
//                       tabs: [
//                         Tab(text: 'Fines'),
//                         Tab(text: 'License'),
//                         Tab(text: 'More Info'),
//                       ],
//                     ),
//                     Expanded(
//                       child: TabBarView(
//                         children: [
//                           // Fines Tab
//                           Center(child: Text('No fines found.')),
//                           // License Tab
//                           Center(child: Text('License details here.')),
//                           // More Info Tab
//                           Center(child: Text('More information here.')),
//                         ],
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//             SizedBox(height: 20),
//             // Button to Visit Website
//             Center(
//               child:
//               ElevatedButton(
//                 onPressed: _launchUrl,
//                 child: Text("Check Your Vehicle",style: TextStyle(color: Colors.white),),
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: Colors.green,
//                   padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
//                   textStyle: TextStyle(fontSize: 16),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
