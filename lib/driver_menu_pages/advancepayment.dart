// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:image_picker/image_picker.dart';

// class AdvancedPaymentAppealPage extends StatefulWidget {
//   @override
//   _AdvancedPaymentAppealPageState createState() =>
//       _AdvancedPaymentAppealPageState();
// }

// class _AdvancedPaymentAppealPageState extends State<AdvancedPaymentAppealPage> {
//   final _formKey = GlobalKey<FormState>();
//   final _amountController = TextEditingController();
//   final _purposeController = TextEditingController();
//   final _remarksController = TextEditingController();
//   XFile? _supportingDocument;

//   // Simulating admin data
//   final Map<String, dynamic> _adminPaymentDetails = {
//     "date": "26 Jan 2025",
//     "time": "3:45 PM",
//     "method": "GPay",
//     "screenshot": "path/to/admin-uploaded-screenshot.jpg"
//   };

//   Future<void> _pickDocument() async {
//     final ImagePicker _picker = ImagePicker();
//     final XFile? document = await _picker.pickImage(source: ImageSource.gallery);
//     if (document != null) {
//       setState(() {
//         _supportingDocument = document;
//       });
//     }
//   }

//   void _submitAppeal() {
//     if (_formKey.currentState!.validate()) {
//       // Navigate to payment details screen after submission
//       Navigator.push(
//         context,
//         MaterialPageRoute(
//           builder: (context) => PaymentDetailsScreen(paymentDetails: _adminPaymentDetails),
//         ),
//       );

//       // Clear the form after submission
//       _formKey.currentState!.reset();
//       _amountController.clear();
//       _purposeController.clear();
//       _remarksController.clear();
//       setState(() {
//         _supportingDocument = null;
//       });
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         iconTheme: IconThemeData(color: Colors.white),
//         title: Text(
//           'Advanced Payment (उन्नत भुगतान)',
//           style: TextStyle(color: Colors.white),
//         ),
//         backgroundColor: Color.fromRGBO(45, 60, 99, 1),
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: SingleChildScrollView(
//           child: Form(
//             key: _formKey,
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   'Submit an Appeal for Advanced Payment \n (उन्नत भुगतान के लिए अपील सबमिट करें)',
//                   style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
//                 ),
//                 SizedBox(height: 16),

//                 // Amount Field
//                 TextFormField(
//                   controller: _amountController,
//                   maxLength: 5,
//                   decoration: InputDecoration(
//                     labelText: 'Amount in Rupees (राशि (रुपये में))',
//                     border: OutlineInputBorder(),
//                   ),
//                   keyboardType: TextInputType.number,
//                   validator: (value) {
//                     if (value == null || value.isEmpty) {
//                       return 'Please enter the amount';
//                     }
//                     if (double.tryParse(value) == null || double.parse(value) <= 0) {
//                       return 'Please enter a valid amount';
//                     }
//                     return null;
//                   },
//                 ),
//                 SizedBox(height: 16),

//                 // Purpose Field
//                 TextFormField(
//                   controller: _purposeController,
//                   decoration: InputDecoration(
//                     labelText: 'Purpose of Payment (भुगतान का उद्देश्य)',
//                     border: OutlineInputBorder(),
//                   ),
//                   validator: (value) {
//                     if (value == null || value.isEmpty) {
//                       return 'Please enter the purpose';
//                     }
//                     return null;
//                   },
//                 ),
//                 SizedBox(height: 16),

//                 // Remarks Field
//                 TextFormField(
//                   controller: _remarksController,
//                   decoration: InputDecoration(
//                     labelText: 'Remarks (टिप्पणी)',
//                     border: OutlineInputBorder(),
//                   ),
//                   maxLines: 3,
//                 ),
//                 SizedBox(height: 16),

//                 // Upload Supporting Document
//                 GestureDetector(
//                   onTap: _pickDocument,
//                   child: Container(
//                     height: 150,
//                     width: double.infinity,
//                     decoration: BoxDecoration(
//                       border: Border.all(color: Colors.grey),
//                       borderRadius: BorderRadius.circular(8),
//                     ),
//                     child: _supportingDocument == null
//                         ? Center(
//                       child: Text(
//                         'Tap to Upload Supporting Document',
//                         style: TextStyle(color: Colors.grey),
//                       ),
//                     )
//                         : Image.file(
//                       File(_supportingDocument!.path),
//                       fit: BoxFit.cover,
//                     ),
//                   ),
//                 ),
//                 SizedBox(height: 16),

//                 // Submit Button
//                 Center(
//                   child: ElevatedButton(
//                     onPressed: _submitAppeal,
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: Colors.green,
//                       padding:
//                       EdgeInsets.symmetric(horizontal: 40, vertical: 12),
//                     ),
//                     child: Text(
//                       'Submit Appeal',
//                       style: TextStyle(fontSize: 18, color: Colors.white),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

// // New Screen to Display Payment Details
// class PaymentDetailsScreen extends StatelessWidget {
//   final Map<String, dynamic> paymentDetails;

//   const PaymentDetailsScreen({required this.paymentDetails});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         iconTheme: IconThemeData(
//           color: Colors.white
//         ),
//         title: Text(
//           'Payment Details (भुगतान विवरण)',
//           style: TextStyle(color: Colors.white),
//         ),
//         backgroundColor: Color.fromRGBO(45, 60, 99, 1),
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(
//               'Payment Date: ${paymentDetails["date"]}',
//               style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//             ),
//             SizedBox(height: 8),
//             Text(
//               'Payment Time: ${paymentDetails["time"]}',
//               style: TextStyle(fontSize: 16),
//             ),
//             SizedBox(height: 8),
//             Text(
//               'Payment Method: ${paymentDetails["method"]}',
//               style: TextStyle(fontSize: 16),
//             ),
//             SizedBox(height: 16),
//             Text(
//               'Payment Screenshot:',
//               style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//             ),
//             SizedBox(height: 8),
//             Expanded(
//               child: paymentDetails["screenshot"] != null
//                   ? Image.asset(
//                 paymentDetails["screenshot"],
//                 fit: BoxFit.contain,
//               )
//                   : Center(child: Text('No screenshot available')),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
