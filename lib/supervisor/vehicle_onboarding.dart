// import 'package:classic_logistics/constants/app_colors.dart';
// import 'package:classic_logistics/widget/custom_dropdown.dart';
// import 'package:flutter/material.dart';
// import 'package:speech_to_text/speech_to_text.dart' as stt;

// class VehicleOnboarding extends StatefulWidget {
//   @override
//   _VehicleOnboardingState createState() => _VehicleOnboardingState();
// }

// class _VehicleOnboardingState extends State<VehicleOnboarding> {
//   final _formKey = GlobalKey<FormState>();
//   final _tripIdController = TextEditingController();
//   final _vehicleNumberController = TextEditingController();
//   final _dateTimeController = TextEditingController();
//   final _remarksController = TextEditingController();

//   String? _vehicleSegment;
//   String? _fuelLevel;
//   late stt.SpeechToText _speech;
//   bool _isListening = false;
//   @override
//   void initState() {
//     super.initState();
//     _speech = stt.SpeechToText();
//   }

//   Future<void> _startListening(TextEditingController controller) async {
//     bool available = await _speech.initialize(
//       onStatus: (val) => print('onStatus: $val'),
//       onError: (val) => print('onError: $val'),
//     );
//     if (available) {
//       setState(() => _isListening = true);
//       _speech.listen(onResult: (val) {
//         setState(() {
//           controller.text = val.recognizedWords;
//         });
//       });
//     }
//   }

//   Future<void> _stopListening() async {
//     await _speech.stop();
//     setState(() => _isListening = false);
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         iconTheme: IconThemeData(color: Colors.white),
//         title: Text(
//           'Vehicle Onboarding (वाहन ऑनबोर्डिंग)',
//           style: TextStyle(color: Colors.white),
//         ),
//         backgroundColor: Color.fromRGBO(45, 60, 99, 1),
//       ),
//       body: SafeArea(
//         child: SingleChildScrollView(
//           padding: const EdgeInsets.all(16.0),
//           child: Form(
//             key: _formKey,
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 _sectionTitle('Vehicle Information (वाहन जानकारी)'),
//                 _buildInputFieldWithMic(
//                   label: 'Vehicle Number (वाहन संख्या)',
//                   controller: _vehicleNumberController,
//                   hintText: 'UP-32-XY-1234',
//                 ),
//                 SizedBox(height: 12),
//                 _buildInputFieldWithMic(
//                   label: 'Client Name (ग्राहक नाम)',
//                   controller: _tripIdController,
//                 ),
//                 SizedBox(height: 12),
//                 _buildInputFieldWithMic(
//                   label: 'Date & Time (तारीख और समय)',
//                   controller: _dateTimeController,
//                   keyboardType: TextInputType.datetime,
//                 ),
//                 SizedBox(height: 20),
//                 _sectionTitle('Details & Condition (विवरण और स्थिति)'),
//                 CustomDropdown(
//                   label: 'Vehicle Segment (वाहन खंड)',
//                   value: _vehicleSegment,
//                   // items: {
//                   //   'tata_ace': 'Tata Ace',
//                   //   'pickup': 'Pickup',
//                   // },
//                   onChanged: (value) => setState(() => _vehicleSegment = value), items: [],
//                 ),
//                 SizedBox(height: 20),
//                 CustomDropdown(
//                   label: 'Fuel Level (ईंधन स्तर)',
//                   value: _fuelLevel,
//                   items:[],
//                   onChanged: (value) => setState(() => _fuelLevel = value),
//                 ),
//                 SizedBox(height: 20),
//                 _sectionTitle('Remarks (टिप्पणी)'),
//                 _buildInputFieldWithMic(
//                   label: 'Remarks',
//                   controller: _remarksController,
//                   maxLines: 3,
//                 ),
//                 SizedBox(height: 24),
//                 Center(
//                   child: ElevatedButton.icon(
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: Colors.green,
//                       padding:
//                           EdgeInsets.symmetric(horizontal: 24, vertical: 12),
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(12),
//                       ),
//                     ),
//                     label: Text(
//                       'Submit (जमा करें)',
//                       style: TextStyle(color: Colors.white, fontSize: 16),
//                     ),
//                     onPressed: () {
//                       if (_formKey.currentState!.validate()) {
//                         ScaffoldMessenger.of(context).showSnackBar(
//                           SnackBar(
//                               content: Text('Vehicle Onboarding Submitted')),
//                         );
//                         _formKey.currentState!.reset();
//                       } else {
//                         ScaffoldMessenger.of(context).showSnackBar(
//                           SnackBar(
//                               content:
//                                   Text('Please complete all required fields.')),
//                         );
//                       }
//                     },
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildInputFieldWithMic({
//     required String label,
//     required TextEditingController controller,
//     TextInputType keyboardType = TextInputType.text,
//     int maxLines = 1,
//     String? hintText,
//   }) {
//     return Row(
//       children: [
//         Expanded(
//           child: TextFormField(
//             controller: controller,
//             keyboardType: keyboardType,
//             maxLines: maxLines,
//             decoration: InputDecoration(
//               labelText: label,
//               hintText: hintText,
//               border: OutlineInputBorder(
//                 borderRadius: BorderRadius.circular(12),
//               ),
//               suffixIcon: IconButton(
//                 icon: Icon(_isListening ? Icons.mic : Icons.mic_none),
//                 onPressed: () {
//                   if (_isListening) {
//                     _stopListening();
//                   } else {
//                     _startListening(controller);
//                   }
//                 },
//               ),
//             ),
//             validator: (value) {
//               if (value == null || value.isEmpty) {
//                 return 'Please enter $label';
//               }
//               return null;
//             },
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _sectionTitle(String title) {
//     return Padding(
//       padding: const EdgeInsets.only(bottom: 8.0),
//       child: Text(
//         title,
//         style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//       ),
//     );
//   }

//   // Widget _buildDropdown({
//   //   required String label,
//   //   required String? value,
//   //   required Map<String, String> items,
//   //   required void Function(String?) onChanged,
//   //   Color fillColor = AppColors.white, // Light grey background
//   // }) {
//   //   return DropdownButtonFormField<String>(
//   //     value: value,
//   //     items: items.entries
//   //         .map((e) => DropdownMenuItem(
//   //               value: e.key,
//   //               child: Text(
//   //                 e.value,
//   //                 style: TextStyle(fontSize: 14), // Text style inside dropdown
//   //               ),
//   //             ))
//   //         .toList(),
//   //     decoration: InputDecoration(
//   //       labelText: label,
//   //       filled: true,
//   //       fillColor: fillColor, // Background color of the dropdown field
//   //       border: OutlineInputBorder(
//   //         borderRadius: BorderRadius.circular(12),
//   //       ),
//   //     ),
//   //     dropdownColor: AppColors.accentGreen, // Background of the opened dropdown
//   //     borderRadius: BorderRadius.circular(12), // Rounded menu
//   //     onChanged: onChanged,
//   //     validator: (val) => val == null ? 'Please select $label' : null,
//   //   );
//   // }

//   // Widget _buildDropdown({
//   //   required String label,
//   //   required String? value,
//   //   required Map<String, String> items,
//   //   required void Function(String?) onChanged,
//   //   Color backgroundColor = const Color(0xFFF0F2F5),
//   // }) {
//   //   return DropdownButtonHideUnderline(
//   //     child: Container(
//   //       decoration: BoxDecoration(
//   //         color: backgroundColor,
//   //         borderRadius: BorderRadius.circular(12),
//   //         border: Border.all(color: Colors.grey.shade400, width: 1),
//   //       ),
//   //       padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
//   //       child: DropdownButtonFormField<String>(
//   //         value: value,
//   //         decoration: InputDecoration(
//   //           labelText: label,
//   //           labelStyle: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
//   //           border: InputBorder.none,
//   //         ),
//   //         icon: Icon(Icons.keyboard_arrow_down_rounded,
//   //             color: Colors.grey.shade800),
//   //         dropdownColor: Colors.white,
//   //         borderRadius: BorderRadius.circular(12),
//   //         style: TextStyle(color: Colors.black, fontSize: 15),
//   //         items: items.entries
//   //             .map((e) => DropdownMenuItem(
//   //                   value: e.key,
//   //                   child: Padding(
//   //                     padding: const EdgeInsets.symmetric(vertical: 8.0),
//   //                     child: Text(
//   //                       e.value,
//   //                       style: TextStyle(
//   //                           fontSize: 14, fontWeight: FontWeight.w400),
//   //                     ),
//   //                   ),
//   //                 ))
//   //             .toList(),
//   //         onChanged: onChanged,
//   //         validator: (val) => val == null ? 'Please select $label' : null,
//   //       ),
//   //     ),
//   //   );
//   // }
// }
