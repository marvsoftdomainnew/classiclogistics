// // Help and Support Page
// import 'package:flutter/material.dart';

// class HelpAndSupportPage extends StatelessWidget {
//   const HelpAndSupportPage({Key? key}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         iconTheme: IconThemeData(
//             color: Colors.white
//         ),

//         title: Center(child: const Text('Help & Support',style: TextStyle(color: Colors.white),)),
//         backgroundColor:Color.fromRGBO(45, 60, 99,2),
//       ),
//       body: SingleChildScrollView(
//         child: Padding(
//           padding: const EdgeInsets.all(16.0),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               const Text(
//                 'We are here to help you!',
//                 style: TextStyle(
//                   fontSize: 24,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//               const SizedBox(height: 16),
//               const Text(
//                 'If you have any questions or need assistance, please reach out to us using one of the options below.',
//                 style: TextStyle(fontSize: 16),
//               ),
//               const SizedBox(height: 24),
//               const Text(
//                 'Contact Us:',
//                 style: TextStyle(
//                   fontSize: 20,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//               const SizedBox(height: 16),
//               ListTile(
//                 leading: const Icon(Icons.phone, color:Color.fromRGBO(45, 60, 99,2),),
//                 title: const Text('Call Us'),
//                 subtitle: const Text('+91 12345 67890'),
//                 onTap: () {
//                   // Add call functionality here
//                 },
//               ),
//               ListTile(
//                 leading: const Icon(Icons.email, color:Color.fromRGBO(45, 60, 99,2),),
//                 title: const Text('Email Us'),
//                 subtitle: const Text('support@example.com'),
//                 onTap: () {
//                   // Add email functionality here
//                 },
//               ),
//               // ListTile(
//               //   leading: const Icon(Icons.chat, color: Colors.orange),
//               //   title: const Text('Chat with Us'),
//               //   subtitle: const Text('Start a live chat with our support team'),
//               //   onTap: () {
//               //     // Add chat functionality here
//               //   },
//               // ),
//               const SizedBox(height: 24),
//               const Text(
//                 'FAQs:',
//                 style: TextStyle(
//                   fontSize: 20,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//               const SizedBox(height: 16),
//               ExpansionTile(
//                 title: const Text('How can I Use?'),
//                 children: const [
//                   Padding(
//                     padding: EdgeInsets.all(8.0),
//                     child: Text(
//                       'To register the driver, go to the driver Booking screen, select your detail, choose a date and time, and confirm your register form.',
//                     ),
//                   ),
//                 ],
//               ),
//               ExpansionTile(
//                 title: const Text('What is the cancellation policy?'),
//                 children: const [
//                   Padding(
//                     padding: EdgeInsets.all(8.0),
//                     child: Text(
//                       'You can cancel your booking up to 24 hours before the scheduled time for a full refund.',
//                     ),
//                   ),
//                 ],
//               ),
//               ExpansionTile(
//                 title: const Text('How can I contact customer support?'),
//                 children: const [
//                   Padding(
//                     padding: EdgeInsets.all(8.0),
//                     child: Text(
//                       'You can contact us via phone, email, or live chat. Our support team is available 24/7.',
//                     ),
//                   ),
//                 ],
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
