// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:speech_to_text/speech_to_text.dart' as stt;

// class VehicleOnboardingsupervisor extends StatefulWidget {
//   @override
//   _VehicleOnboardingsupervisorState createState() => _VehicleOnboardingsupervisorState();
// }
// class _VehicleOnboardingsupervisorState extends State<VehicleOnboardingsupervisor> {
//   final _formKey = GlobalKey<FormState>();
//   final _tripIdController = TextEditingController();
//   final _vehicleNumberController = TextEditingController();
//   final _dateTimeController = TextEditingController();
//   final _remarksController = TextEditingController();
//   String? _vehicleStatus;
//   String? _fuelLevel;
//   String? _vehicleSegment;
//   late stt.SpeechToText _speech;
//   bool _isListening = false;
//   XFile? _fuelPhoto;
//   XFile? _driverVideo; // Driver consignment video
//   List<XFile?> _vehicleStatusPhotos = [null, null, null, null];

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

//   Future<void> _pickImage(ImageSource source, Function(XFile?) callback) async {
//     final ImagePicker _picker = ImagePicker();
//     final XFile? image = await _picker.pickImage(source: source);
//     setState(() {
//       callback(image);
//     });
//   }

//   Future<void> _pickVideo(ImageSource source) async {
//     final ImagePicker _picker = ImagePicker();
//     final XFile? video = await _picker.pickVideo(source: source);
//     setState(() {
//       _driverVideo = video;
//     });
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
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: SingleChildScrollView(
//           child: Form(
//             key: _formKey,
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   'Vehicle Onboarding Form (वाहन ऑनबोर्डिंग फॉर्म)',
//                   style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
//                 ),
//                 SizedBox(height: 16),
//                 _buildInputFieldWithMic(
//                   label: 'Vehicle Number (वाहन संख्या)',
//                   controller: _vehicleNumberController,
//                   hintText: 'UP-32-XY-1234',
//                 ),
//                 SizedBox(height: 16),
//                 _buildInputFieldWithMic(
//                   label: 'Client Name (ग्राहक नाम)',
//                   controller: _tripIdController,
//                 ),
//                 SizedBox(height: 16),
//                 _buildInputFieldWithMic(
//                   label: 'Date & Time of Onboarding (ऑनबोर्डिंग की तारीख और समय)',
//                   controller: _dateTimeController,
//                   keyboardType: TextInputType.datetime,
//                 ),
//                 SizedBox(height: 16),
//                 DropdownButtonFormField<String>(
//                   value: _vehicleSegment,
//                   items: [
//                     DropdownMenuItem(child: Text('Tata Ace'), value: 'tata_ace'),
//                     DropdownMenuItem(child: Text('Pickup'), value: 'pickup'),
//                   ],
//                   decoration: InputDecoration(
//                     labelText: 'Vehicle Segment (वाहन खंड)',
//                     border: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                   ),
//                   onChanged: (value) {
//                     setState(() {
//                       _vehicleSegment = value;
//                     });
//                   },
//                   validator: (value) {
//                     if (value == null) {
//                       return 'Please select the Vehicle Segment';
//                     }
//                     return null;
//                   },
//                 ),
//                 SizedBox(height: 16),
//                 Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     DropdownButtonFormField<String>(
//                       value: _vehicleStatus,
//                       items: [
//                         DropdownMenuItem(
//                           child: Text('Good Condition (अच्छी स्थिति)'),
//                           value: 'good',
//                         ),
//                         DropdownMenuItem(
//                           child: Text('Medium Condition (मध्यम स्थिति)'),
//                           value: 'medium',
//                         ),
//                         DropdownMenuItem(
//                           child: Text('Bad Condition (खराब स्थिति)'),
//                           value: 'bad',
//                         ),
//                       ],
//                       decoration: InputDecoration(
//                         labelText: 'Vehicle Status (वाहन स्थिति)',
//                         border: OutlineInputBorder(
//                           borderRadius: BorderRadius.circular(12),
//                         ),
//                       ),
//                       onChanged: (value) {
//                         setState(() {
//                           _vehicleStatus = value;
//                         });
//                       },
//                       validator: (value) {
//                         if (value == null) {
//                           return 'Please select the Vehicle Status';
//                         }
//                         return null;
//                       },
//                     ),
//                     SizedBox(height: 16),
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                       children: [
//                         Text('Front Side Photo \n (सामने की ओर का फोटो)',style: TextStyle(fontSize: 10,fontWeight: FontWeight.bold),),
//                         Text('Left Side Photo \n (बाईं ओर का फोटो)',style: TextStyle(fontSize: 10,fontWeight: FontWeight.bold)),
//                         Text('Right Side Photo \n (दाहिनी ओर का फोटो)',style: TextStyle(fontSize: 10,fontWeight: FontWeight.bold)),
//                         Text('Back side Photo \n (पीछे की ओर फोटो)',style: TextStyle(fontSize:10,fontWeight: FontWeight.bold)),

//                       ],
//                     ),

//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                       children: List.generate(4, (index) {
//                         return GestureDetector(
//                           onTap: () => _pickImage(
//                               ImageSource.camera, (image) => _vehicleStatusPhotos[index] = image),
//                           child: CircleAvatar(
//                             radius: 35,
//                             backgroundColor: Colors.grey[300],
//                             backgroundImage: _vehicleStatusPhotos[index] != null
//                                 ? FileImage(File(_vehicleStatusPhotos[index]!.path))
//                                 : null,
//                             child: _vehicleStatusPhotos[index] == null
//                                 ? Icon(Icons.camera_alt, size: 30, color: Colors.grey[700])
//                                 : null,
//                           ),
//                         );
//                       }),
//                     ),
//                   ],
//                 ),
//                 SizedBox(height: 16),
//                 DropdownButtonFormField<String>(
//                   value: _fuelLevel,
//                   items: [
//                     DropdownMenuItem(child: Text('Full (भरा हुआ)'), value: 'full'),
//                     DropdownMenuItem(child: Text('Half (आधा)'), value: 'half'),
//                     DropdownMenuItem(child: Text('Low (कम)'), value: 'low'),
//                   ],
//                   decoration: InputDecoration(
//                     labelText: 'Fuel Level (ईंधन स्तर)',
//                     border: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                   ),
//                   onChanged: (value) {
//                     setState(() {
//                       _fuelLevel = value;
//                     });
//                   },
//                   validator: (value) {
//                     if (value == null) {
//                       return 'Please select the Fuel Level';
//                     }
//                     return null;
//                   },
//                 ),
//                 SizedBox(height: 16),
//                 GestureDetector(
//                   onTap: () => _pickImage(ImageSource.camera, (image) => _fuelPhoto = image),
//                   child: CircleAvatar(
//                     radius: 35,
//                     backgroundColor: Colors.grey[300],
//                     backgroundImage: _fuelPhoto != null ? FileImage(File(_fuelPhoto!.path)) : null,
//                     child: _fuelPhoto == null
//                         ? Icon(Icons.camera_alt, size: 30, color: Colors.grey[700])
//                         : null,
//                   ),
//                 ),
//                 SizedBox(height: 16),
//                 _buildInputFieldWithMic(
//                   label: 'Remarks (टिप्पणी)',
//                   controller: _remarksController,
//                   maxLines: 3,
//                 ),
//                 SizedBox(height: 16),
//                 Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       'Driver Consignment Video (ड्राइवर कंसाइनमेंट वीडियो)',
//                       style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//                     ),
//                     SizedBox(height: 8),
//                     GestureDetector(
//                       onTap: () => _pickVideo(ImageSource.camera),
//                       child: CircleAvatar(
//                         radius: 30,
//                         backgroundColor: Colors.grey[300],
//                         backgroundImage: _driverVideo != null
//                             ? FileImage(File(_driverVideo!.path))
//                             : null,
//                         child: _driverVideo == null
//                             ? Icon(Icons.videocam, size: 30, color: Colors.grey[700])
//                             : null,
//                       ),
//                     ),
//                     if (_driverVideo != null)
//                       Padding(
//                         padding: const EdgeInsets.only(top: 8.0),
//                         child: Text(
//                           'Video uploaded successfully!',
//                           style: TextStyle(color: Colors.green, fontSize: 12),
//                         ),
//                       ),
//                   ],
//                 ),
//                 SizedBox(height: 16),
//                 Center(
//                   child: ElevatedButton(
//                     style: ElevatedButton.styleFrom(
//                         backgroundColor: Colors.green
//                     ),
//                     onPressed: () {
//                       if (_formKey.currentState!.validate() &&
//                           _vehicleStatusPhotos.every((photo) => photo != null) &&
//                           _fuelPhoto != null &&
//                           _driverVideo != null) {
//                         ScaffoldMessenger.of(context).showSnackBar(
//                           SnackBar(content: Text('Vehicle Onboarding Submitted')),
//                         );
//                         _formKey.currentState!.reset();
//                       } else {
//                         ScaffoldMessenger.of(context).showSnackBar(
//                           SnackBar(
//                               content: Text(
//                                   'Please complete all required fields and upload photos and video.')),
//                         );
//                       }
//                     },
//                     child: Text('Submit (जमा करना)',style: TextStyle(color: Colors.white),),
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
// }
