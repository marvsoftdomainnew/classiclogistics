// // import 'dart:io';
// // import 'package:flutter/material.dart';
// // import 'package:image_picker/image_picker.dart';
// // import 'package:speech_to_text/speech_to_text.dart' as stt;

// // class VehicleOnboarding extends StatefulWidget {
// //   @override
// //   _VehicleOnboardingState createState() => _VehicleOnboardingState();
// // }

// // class _VehicleOnboardingState extends State<VehicleOnboarding> {
// //   final _formKey = GlobalKey<FormState>();
// //   final _tripIdController = TextEditingController();
// //   final _vehicleNumberController = TextEditingController();
// //   final _dateTimeController = TextEditingController();
// //   final _remarksController = TextEditingController();
// //   String? _vehicleStatus;
// //   String? _fuelLevel;
// //   String? _vehicleSegment;
// //   late stt.SpeechToText _speech;
// //   bool _isListening = false;
// //   XFile? _fuelPhoto;
// //   XFile? _driverVideo; // Driver consignment video
// //   List<XFile?> _vehicleStatusPhotos = [null, null, null, null];

// //   @override
// //   void initState() {
// //     super.initState();
// //     _speech = stt.SpeechToText();
// //   }

// //   Future<void> _startListening(TextEditingController controller) async {
// //     bool available = await _speech.initialize(
// //       onStatus: (val) => print('onStatus: $val'),
// //       onError: (val) => print('onError: $val'),
// //     );
// //     if (available) {
// //       setState(() => _isListening = true);
// //       _speech.listen(onResult: (val) {
// //         setState(() {
// //           controller.text = val.recognizedWords;
// //         });
// //       });
// //     }
// //   }

// //   Future<void> _stopListening() async {
// //     await _speech.stop();
// //     setState(() => _isListening = false);
// //   }

// //   Future<void> _pickImage(ImageSource source, Function(XFile?) callback) async {
// //     final ImagePicker _picker = ImagePicker();
// //     final XFile? image = await _picker.pickImage(source: source);
// //     setState(() {
// //       callback(image);
// //     });
// //   }

// //   Future<void> _pickVideo(ImageSource source) async {
// //     final ImagePicker _picker = ImagePicker();
// //     final XFile? video = await _picker.pickVideo(source: source);
// //     setState(() {
// //       _driverVideo = video;
// //     });
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       appBar: AppBar(
// //         iconTheme: IconThemeData(color: Colors.white),
// //         title: Text(
// //           'Vehicle Onboarding (वाहन ऑनबोर्डिंग)',
// //           style: TextStyle(color: Colors.white),
// //         ),
// //         backgroundColor: Color.fromRGBO(45, 60, 99, 1),
// //       ),
// //       body: Padding(
// //         padding: const EdgeInsets.all(16.0),
// //         child: SingleChildScrollView(
// //           child: Form(
// //             key: _formKey,
// //             child: Column(
// //               crossAxisAlignment: CrossAxisAlignment.start,
// //               children: [
// //                 Text(
// //                   'Vehicle Onboarding Form (वाहन ऑनबोर्डिंग फॉर्म)',
// //                   style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
// //                 ),
// //                 SizedBox(height: 16),
// //                 _buildInputFieldWithMic(
// //                   label: 'Vehicle Number (वाहन संख्या)',
// //                   controller: _vehicleNumberController,
// //                   hintText: 'UP-32-XY-1234',
// //                 ),
// //                 SizedBox(height: 16),
// //                 _buildInputFieldWithMic(
// //                   label: 'Client Name (ग्राहक नाम)',
// //                   controller: _tripIdController,
// //                 ),
// //                 SizedBox(height: 16),
// //                 _buildInputFieldWithMic(
// //                   label:
// //                       'Date & Time of Onboarding (ऑनबोर्डिंग की तारीख और समय)',
// //                   controller: _dateTimeController,
// //                   keyboardType: TextInputType.datetime,
// //                 ),
// //                 SizedBox(height: 16),
// //                 DropdownButtonFormField<String>(
// //                   value: _vehicleSegment,
// //                   items: [
// //                     DropdownMenuItem(
// //                         child: Text('Tata Ace'), value: 'tata_ace'),
// //                     DropdownMenuItem(child: Text('Pickup'), value: 'pickup'),
// //                   ],
// //                   decoration: InputDecoration(
// //                     labelText: 'Vehicle Segment (वाहन खंड)',
// //                     border: OutlineInputBorder(
// //                       borderRadius: BorderRadius.circular(12),
// //                     ),
// //                   ),
// //                   onChanged: (value) {
// //                     setState(() {
// //                       _vehicleSegment = value;
// //                     });
// //                   },
// //                   validator: (value) {
// //                     if (value == null) {
// //                       return 'Please select the Vehicle Segment';
// //                     }
// //                     return null;
// //                   },
// //                 ),
// //                 SizedBox(height: 16),
// //                 // Column(
// //                 //   crossAxisAlignment: CrossAxisAlignment.start,
// //                 //   children: [
// //                 //     DropdownButtonFormField<String>(
// //                 //       value: _vehicleStatus,
// //                 //       items: [
// //                 //         DropdownMenuItem(
// //                 //           child: Text('Good Condition (अच्छी स्थिति)'),
// //                 //           value: 'good',
// //                 //         ),
// //                 //         DropdownMenuItem(
// //                 //           child: Text('Medium Condition (मध्यम स्थिति)'),
// //                 //           value: 'medium',
// //                 //         ),
// //                 //         DropdownMenuItem(
// //                 //           child: Text('Bad Condition (खराब स्थिति)'),
// //                 //           value: 'bad',
// //                 //         ),
// //                 //       ],
// //                 //       decoration: InputDecoration(
// //                 //         labelText: 'Vehicle Status (वाहन स्थिति)',
// //                 //         border: OutlineInputBorder(
// //                 //           borderRadius: BorderRadius.circular(12),
// //                 //         ),
// //                 //       ),
// //                 //       onChanged: (value) {
// //                 //         setState(() {
// //                 //           _vehicleStatus = value;
// //                 //         });
// //                 //       },
// //                 //       validator: (value) {
// //                 //         if (value == null) {
// //                 //           return 'Please select the Vehicle Status';
// //                 //         }
// //                 //         return null;
// //                 //       },
// //                 //     ),
// //                 //     SizedBox(height: 16),
// //                     // Row(
// //                     //   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
// //                     //   children: [
// //                     //     Text('Front Side Photo \n (सामने की ओर का फोटो)',style: TextStyle(fontSize: 10,fontWeight: FontWeight.bold),),
// //                     //     Text('Left Side Photo \n (बाईं ओर का फोटो)',style: TextStyle(fontSize: 10,fontWeight: FontWeight.bold)),
// //                     //     Text('Right Side Photo \n (दाहिनी ओर का फोटो)',style: TextStyle(fontSize: 10,fontWeight: FontWeight.bold)),
// //                     //     Text('Back side Photo \n (पीछे की ओर फोटो)',style: TextStyle(fontSize:10,fontWeight: FontWeight.bold)),

// //                     //   ],
// //                     // ),

// //                     // Row(
// //                     //   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
// //                     //   children: List.generate(4, (index) {
// //                     //     return GestureDetector(
// //                     //       onTap: () => _pickImage(ImageSource.camera,
// //                     //           (image) => _vehicleStatusPhotos[index] = image),
// //                     //       child: CircleAvatar(
// //                     //         radius: 35,
// //                     //         backgroundColor: Colors.grey[300],
// //                     //         backgroundImage: _vehicleStatusPhotos[index] != null
// //                     //             ? FileImage(
// //                     //                 File(_vehicleStatusPhotos[index]!.path))
// //                     //             : null,
// //                     //         child: _vehicleStatusPhotos[index] == null
// //                     //             ? Icon(Icons.camera_alt,
// //                     //                 size: 30, color: Colors.grey[700])
// //                     //             : null,
// //                     //       ),
// //                     //     );
// //                     //   }),
// //                     // ),
// //                 //   ],
// //                 // ),
// //                 SizedBox(height: 16),
// //                 DropdownButtonFormField<String>(
// //                   value: _fuelLevel,
// //                   items: [
// //                     DropdownMenuItem(
// //                         child: Text('Full (भरा हुआ)'), value: 'full'),
// //                     DropdownMenuItem(child: Text('Half (आधा)'), value: 'half'),
// //                     DropdownMenuItem(child: Text('Low (कम)'), value: 'low'),
// //                   ],
// //                   decoration: InputDecoration(
// //                     labelText: 'Fuel Level (ईंधन स्तर)',
// //                     border: OutlineInputBorder(
// //                       borderRadius: BorderRadius.circular(12),
// //                     ),
// //                   ),
// //                   onChanged: (value) {
// //                     setState(() {
// //                       _fuelLevel = value;
// //                     });
// //                   },
// //                   validator: (value) {
// //                     if (value == null) {
// //                       return 'Please select the Fuel Level';
// //                     }
// //                     return null;
// //                   },
// //                 ),
// //                 SizedBox(height: 16),
// //                 // GestureDetector(
// //                 //   onTap: () => _pickImage(
// //                 //       ImageSource.camera, (image) => _fuelPhoto = image),
// //                 //   child: CircleAvatar(
// //                 //     radius: 35,
// //                 //     backgroundColor: Colors.grey[300],
// //                 //     backgroundImage: _fuelPhoto != null
// //                 //         ? FileImage(File(_fuelPhoto!.path))
// //                 //         : null,
// //                 //     child: _fuelPhoto == null
// //                 //         ? Icon(Icons.camera_alt,
// //                 //             size: 30, color: Colors.blue)
// //                 //         : null,
// //                 //   ),
// //                 // ),
// //                 SizedBox(height: 16),
// //                 _buildInputFieldWithMic(
// //                   label: 'Remarks (टिप्पणी)',
// //                   controller: _remarksController,
// //                   maxLines: 3,
// //                 ),
// //                 // SizedBox(height: 16),
// //                 // Column(
// //                 //   crossAxisAlignment: CrossAxisAlignment.start,
// //                 //   children: [
// //                 //     Text(
// //                 //       'Driver Consignment Video (ड्राइवर कंसाइनमेंट वीडियो)',
// //                 //       style:
// //                 //           TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
// //                 //     ),
// //                 //     SizedBox(height: 8),
// //                 //     GestureDetector(
// //                 //       onTap: () => _pickVideo(ImageSource.camera),
// //                 //       child: CircleAvatar(
// //                 //         radius: 30,
// //                 //         backgroundColor: Colors.grey[300],
// //                 //         backgroundImage: _driverVideo != null
// //                 //             ? FileImage(File(_driverVideo!.path))
// //                 //             : null,
// //                 //         child: _driverVideo == null
// //                 //             ? Icon(Icons.videocam,
// //                 //                 size: 30, color: Colors.grey[700])
// //                 //             : null,
// //                 //       ),
// //                 //     ),
// //                 //     if (_driverVideo != null)
// //                 //       Padding(
// //                 //         padding: const EdgeInsets.only(top: 8.0),
// //                 //         child: Text(
// //                 //           'Video uploaded successfully!',
// //                 //           style: TextStyle(color: Colors.green, fontSize: 12),
// //                 //         ),
// //                 //       ),
// //                 //   ],
// //                 // ),
// //                 SizedBox(height: 16),
// //                 Center(
// //                   child: ElevatedButton(
// //                     style:
// //                         ElevatedButton.styleFrom(backgroundColor: Colors.green),
// //                     onPressed: () {}
// //                     //   if (_formKey.currentState!.validate() &&
// //                     //       _vehicleStatusPhotos
// //                     //           .every((photo) => photo != null) &&
// //                     //       _fuelPhoto != null &&
// //                     //       _driverVideo != null) {
// //                     //     ScaffoldMessenger.of(context).showSnackBar(
// //                     //       SnackBar(
// //                     //           content: Text('Vehicle Onboarding Submitted')),
// //                     //     );
// //                     //     _formKey.currentState!.reset();
// //                     //   } else {
// //                     //     ScaffoldMessenger.of(context).showSnackBar(
// //                     //       SnackBar(
// //                     //           content: Text(
// //                     //               'Please complete all required fields and upload photos and video.')),
// //                     //     );
// //                     //   }
// //                     // },
// //                     ,child: Text(
// //                       'Submit (जमा करना)',
// //                       style: TextStyle(color: Colors.white),
// //                     ),
// //                   ),
// //                 ),
// //               ],
// //             ),
// //           ),
// //         ),
// //       ),
// //     );
// //   }

// //   Widget _buildInputFieldWithMic({
// //     required String label,
// //     required TextEditingController controller,
// //     TextInputType keyboardType = TextInputType.text,
// //     int maxLines = 1,
// //     String? hintText,
// //   }) {
// //     return Row(
// //       children: [
// //         Expanded(
// //           child: TextFormField(
// //             controller: controller,
// //             keyboardType: keyboardType,
// //             maxLines: maxLines,
// //             decoration: InputDecoration(
// //               labelText: label,
// //               hintText: hintText,
// //               border: OutlineInputBorder(
// //                 borderRadius: BorderRadius.circular(12),
// //               ),
// //               suffixIcon: IconButton(
// //                 icon: Icon(_isListening ? Icons.mic : Icons.mic_none),
// //                 onPressed: () {
// //                   if (_isListening) {
// //                     _stopListening();
// //                   } else {
// //                     _startListening(controller);
// //                   }
// //                 },
// //               ),
// //             ),
// //             validator: (value) {
// //               if (value == null || value.isEmpty) {
// //                 return 'Please enter $label';
// //               }
// //               return null;
// //             },
// //           ),
// //         ),
// //       ],
// //     );
// //   }
// // }





// // import 'dart:io';
// import 'package:flutter/material.dart';
// // import 'package:image_picker/image_picker.dart';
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

//   // XFile? _fuelPhoto;
//   // XFile? _driverVideo;
//   // List<XFile?> _vehicleStatusPhotos = [null, null, null, null];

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

//   // Future<void> _pickImage(ImageSource source, Function(XFile?) callback) async {
//   //   final ImagePicker _picker = ImagePicker();
//   //   final XFile? image = await _picker.pickImage(source: source);
//   //   setState(() {
//   //     callback(image);
//   //   });
//   // }

//   // Future<void> _pickVideo(ImageSource source) async {
//   //   final ImagePicker _picker = ImagePicker();
//   //   final XFile? video = await _picker.pickVideo(source: source);
//   //   setState(() {
//   //     _driverVideo = video;
//   //   });
//   // }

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
//                 _buildDropdown(
//                   label: 'Vehicle Segment (वाहन खंड)',
//                   value: _vehicleSegment,
//                   items: {
//                     'tata_ace': 'Tata Ace',
//                     'pickup': 'Pickup',
//                   },
//                   onChanged: (value) => setState(() => _vehicleSegment = value),
//                 ),
//                 SizedBox(height: 12),
//                 _buildDropdown(
//                   label: 'Fuel Level (ईंधन स्तर)',
//                   value: _fuelLevel,
//                   items: {
//                     'full': 'Full (भरा हुआ)',
//                     'half': 'Half (आधा)',
//                     'low': 'Low (कम)',
//                   },
//                   onChanged: (value) => setState(() => _fuelLevel = value),
//                 ),
//                 SizedBox(height: 20),

//                 _sectionTitle('Remarks (टिप्पणी)'),
//                 _buildInputFieldWithMic(
//                   label: 'Remarks',
//                   controller: _remarksController,
//                   maxLines: 3,
//                 ),
//                 SizedBox(height: 20),

//                 // _sectionTitle('Media (मीडिया)'),
//                 // _mediaButton(
//                 //   label: 'Capture Fuel Photo',
//                 //   icon: Icons.camera_alt,
//                 //   onTap: () => _pickImage(ImageSource.camera, (img) => _fuelPhoto = img),
//                 // ),
//                 // SizedBox(height: 12),
//                 // _mediaButton(
//                 //   label: 'Record Driver Video',
//                 //   icon: Icons.videocam,
//                 //   onTap: () => _pickVideo(ImageSource.camera),
//                 // ),
//                 // SizedBox(height: 20),

//                 // _sectionTitle('Vehicle Condition Photos'),
//                 // GridView.builder(
//                 //   shrinkWrap: true,
//                 //   physics: NeverScrollableScrollPhysics(),
//                 //   gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//                 //       crossAxisCount: 2, crossAxisSpacing: 10, mainAxisSpacing: 10),
//                 //   itemCount: 4,
//                 //   itemBuilder: (context, index) => GestureDetector(
//                 //     onTap: () => _pickImage(ImageSource.camera, (img) {
//                 //       setState(() => _vehicleStatusPhotos[index] = img);
//                 //     }),
//                 //     child: Container(
//                 //       decoration: BoxDecoration(
//                 //         border: Border.all(color: Colors.grey),
//                 //         borderRadius: BorderRadius.circular(12),
//                 //         image: _vehicleStatusPhotos[index] != null
//                 //             ? DecorationImage(
//                 //                 image: FileImage(File(_vehicleStatusPhotos[index]!.path)),
//                 //                 fit: BoxFit.cover,
//                 //               )
//                 //             : null,
//                 //       ),
//                 //       child: _vehicleStatusPhotos[index] == null
//                 //           ? Center(
//                 //               child: Icon(Icons.add_a_photo, size: 30, color: Colors.grey),
//                 //             )
//                 //           : null,
//                 //     ),
//                 //   ),
//                 // ),
//                 SizedBox(height: 24),

//                 Center(
//                   child: ElevatedButton.icon(
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: Colors.green,
//                       padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(12),
//                       ),
//                     ),
//                     icon: Icon(Icons.check_circle, color: Colors.white),
//                     label: Text(
//                       'Submit (जमा करें)',
//                       style: TextStyle(color: Colors.white, fontSize: 16),
//                     ),
//                     onPressed: () {
//                       if (_formKey.currentState!.validate()) {
//                         ScaffoldMessenger.of(context).showSnackBar(
//                           SnackBar(content: Text('Vehicle Onboarding Submitted')),
//                         );
//                         _formKey.currentState!.reset();
//                       } else {
//                         ScaffoldMessenger.of(context).showSnackBar(
//                           SnackBar(content: Text('Please complete all required fields.')),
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

//   Widget _buildDropdown({
//     required String label,
//     required String? value,
//     required Map<String, String> items,
//     required void Function(String?) onChanged,
//   }) {
//     return DropdownButtonFormField<String>(
//       value: value,
//       items: items.entries
//           .map((e) => DropdownMenuItem(value: e.key, child: Text(e.value)))
//           .toList(),
//       decoration: InputDecoration(
//         labelText: label,
//         border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
//       ),
//       onChanged: onChanged,
//       validator: (val) => val == null ? 'Please select $label' : null,
//     );
//   }

//   // Widget _mediaButton({
//   //   required String label,
//   //   required IconData icon,
//   //   required VoidCallback onTap,
//   // }) {
//   //   return SizedBox(
//   //     width: double.infinity,
//   //     child: ElevatedButton.icon(
//   //       style: ElevatedButton.styleFrom(
//   //         backgroundColor: Colors.blueGrey.shade700,
//   //         padding: EdgeInsets.symmetric(vertical: 12),
//   //         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//   //       ),
//   //       icon: Icon(icon, color: Colors.white),
//   //       label: Text(label, style: TextStyle(color: Colors.white)),
//   //       onPressed: onTap,
//   //     ),
//   //   );
//   // }
// }
