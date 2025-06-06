// import 'package:flutter/material.dart';

// class FeedbackPage extends StatefulWidget {
//   @override
//   _FeedbackPageState createState() => _FeedbackPageState();
// }

// class _FeedbackPageState extends State<FeedbackPage> {
//   final _formKey = GlobalKey<FormState>();
//   int _rating = 0; // Default rating
//   String _feedback = ""; // Feedback input

//   void _submitFeedback() {
//     if (_formKey.currentState!.validate()) {
//       // Logic to handle feedback submission (API call or local storage)
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text("Thank you for your feedback!")),
//       );

//       // Reset the fields after submission
//       setState(() {
//         _rating = 0;
//         _feedback = "";
//       });
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         iconTheme: IconThemeData(
//             color: Colors.white
//         ),
//         title: Center(
//           child:Text("Feedback (प्रतिक्रिया)",style:TextStyle(color:Colors.white)),
//         ),
//         backgroundColor: Colors.green,
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Form(
//           key: _formKey,
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               // Rating Section
//               Text(
//                 "Rate your experience:\n (अपने अनुभव को रेट करें)",
//                 style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//               ),
//               SizedBox(height: 8),
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                 children: List.generate(5, (index) {
//                   return IconButton(
//                     icon: Icon(
//                       _rating > index
//                           ? Icons.star
//                           : Icons.star_border_outlined,
//                       color: Colors.orange,
//                       size: 32,
//                     ),
//                     onPressed: () {
//                       setState(() {
//                         _rating = index + 1;
//                       });
//                     },
//                   );
//                 }),
//               ),
//               SizedBox(height: 16),

//               // Feedback Input Field
//               Text(
//                 "Your Feedback: (आपकी प्रतिक्रिया)",
//                 style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//               ),
//               SizedBox(height: 8),
//               TextFormField(
//                 maxLines: 5,
//                 decoration: InputDecoration(
//                   border: OutlineInputBorder(),
//                   hintText: "Write your feedback here...",
//                 ),
//                 validator: (value) {
//                   if (value == null || value.isEmpty) {
//                     return "Feedback cannot be empty";
//                   }
//                   return null;
//                 },
//                 onChanged: (value) {
//                   _feedback = value;
//                 },
//               ),
//               SizedBox(height: 24),

//               // Submit Button
//               Center(
//                 child: ElevatedButton(
//                   onPressed: _submitFeedback,
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Colors.green,
//                     padding:
//                     EdgeInsets.symmetric(horizontal: 40, vertical: 12),
//                   ),
//                   child: Text(
//                     "Submit Feedback (सबमिट करें)",
//                     style: TextStyle(fontSize: 16, color: Colors.white),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

