// import 'package:flutter/material.dart';
// import 'package:speech_to_text/speech_to_text.dart' as stt;

// class DriverAssetHandoverPage extends StatefulWidget {
//   @override
//   _DriverAssetHandoverPageState createState() =>
//       _DriverAssetHandoverPageState();
// }

// class _DriverAssetHandoverPageState extends State<DriverAssetHandoverPage> {
//   // Fields for tools, details, and remarks
//   final Map<String, dynamic> _tools = {
//     'Jug': {'checked': false, 'detail': TextEditingController()},
//     'Pana': {'checked': false, 'detail': TextEditingController()},
//     'Rod': {'checked': false, 'detail': TextEditingController()},
//     'Stepins': {'checked': false, 'detail': TextEditingController()},
//     'Tyre': {'checked': false, 'detail': TextEditingController()},
//     'Fuel': {'checked': false, 'detail': TextEditingController()},
//   };
//   final _remarksController = TextEditingController();
//   final _handoverToController = TextEditingController();
//   final _newToolController = TextEditingController();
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

//   void _addNewTool() {
//     final newTool = _newToolController.text.trim();
//     if (newTool.isNotEmpty && !_tools.containsKey(newTool)) {
//       setState(() {
//         _tools[newTool] = {'checked': false, 'detail': TextEditingController()};
//       });
//       _newToolController.clear();
//     } else {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text('Tool already exists or invalid input.')),
//       );
//     }
//   }

//   void _submitHandover() {
//     final selectedTools = _tools.entries
//         .where((entry) => entry.value['checked'])
//         .map((entry) =>
//     "${entry.key} (Details: ${entry.value['detail'].text.isEmpty ? 'N/A' : entry.value['detail'].text})")
//         .toList();
//     final remarks = _remarksController.text;
//     final handoverTo = _handoverToController.text;

//     if (handoverTo.isEmpty) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text('Please enter the name of the driver!')),
//       );
//       return;
//     }

//     // Display handover details (You can replace this with backend integration)
//     showDialog(
//       context: context,
//       builder: (context) => AlertDialog(
//         title: Text('Handover Details'),
//         content: Column(
//           mainAxisSize: MainAxisSize.min,
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text('Handover To: $handoverTo'),
//             SizedBox(height: 8),
//             Text('Tools: ${selectedTools.isEmpty ? "None" : selectedTools.join(", ")}'),
//             SizedBox(height: 8),
//             Text('Remarks: ${remarks.isEmpty ? "No remarks" : remarks}'),
//           ],
//         ),
//         actions: [
//           TextButton(
//             onPressed: () => Navigator.pop(context),
//             child: Text('Close'),
//           ),
//         ],
//       ),
//     );

//     // Reset the form
//     setState(() {
//       _tools.forEach((key, value) {
//         value['checked'] = false;
//         value['detail'].clear();
//       });
//       _remarksController.clear();
//       _handoverToController.clear();
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         iconTheme: IconThemeData(color: Colors.white),
//         title: Center(
//           child: Text(
//             'Driver Asset Handover \n (ड्राइवर संपत्ति हैंडओवर)',
//             style: TextStyle(color: Colors.white, fontSize: 20),
//           ),
//         ),
//         backgroundColor: Color.fromRGBO(45, 60, 99, 2),
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: SingleChildScrollView(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               // Handover To Field
//               Text(
//                 'Handover To Driver Name \n (ड्राइवर का नाम) को सौंपें)',
//                 style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//               ),
//               SizedBox(height: 8),
//               TextField(
//                 controller: _handoverToController,
//                 decoration: InputDecoration(
//                   labelText: 'Enter Driver Name (ड्राइवर का नाम दर्ज करें)',
//                   border: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   suffixIcon: IconButton(
//                     icon: Icon(_isListening ? Icons.mic : Icons.mic_none),
//                     onPressed: () {
//                       if (_isListening) {
//                         _stopListening();
//                       } else {
//                         _startListening(_handoverToController);
//                       }
//                     },
//                   ),
//                 ),
//               ),
//               SizedBox(height: 16),

//               // Tools Checklist with Details
//               Text(
//                 'Tools (औजार)',
//                 style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//               ),
//               SizedBox(height: 8),
//               ..._tools.keys.map((tool) {
//                 return Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     CheckboxListTile(
//                       title: Text(tool),
//                       value: _tools[tool]['checked'],
//                       onChanged: (value) {
//                         setState(() {
//                           _tools[tool]['checked'] = value!;
//                         });
//                       },
//                     ),
//                     if (_tools[tool]['checked'])
//                       Padding(
//                         padding: const EdgeInsets.only(left: 16.0),
//                         child: TextField(
//                           controller: _tools[tool]['detail'],
//                           decoration: InputDecoration(
//                             labelText: 'Enter $tool details (विवरण दर्ज करें)',
//                             border: OutlineInputBorder(
//                               borderRadius: BorderRadius.circular(12),
//                             ),
//                           ),
//                         ),
//                       ),
//                   ],
//                 );
//               }).toList(),
//               // SizedBox(height: 16),


//               // Add New Tool Field
//               Padding(
//                 padding: const EdgeInsets.all(16.0),
//                 child: Row(
//                   children: [
//                     Expanded(
//                       child: TextField(
//                         controller: _newToolController,
//                         decoration: InputDecoration(
//                           labelText: 'Add a New Tool (एक नया टूल जोड़ें)',
//                           border: OutlineInputBorder(
//                             borderRadius: BorderRadius.circular(12),
//                           ),
//                           suffixIcon: IconButton(
//                             icon: Icon(_isListening ? Icons.mic : Icons.mic_none),
//                             onPressed: () {
//                               if (_isListening) {
//                                 _stopListening();
//                               } else {
//                                 _startListening(_newToolController);
//                               }
//                             },
//                           ),
//                         ),
//                       ),
//                     ),
//                     IconButton(
//                       icon: Icon(Icons.add),
//                       onPressed: _addNewTool,
//                     ),
//                   ],
//                 ),
//               ),
//               // SizedBox(height: 16),

//               // Remarks Field
//               Padding(
//                 padding: const EdgeInsets.all(16.0),
//                 child: Text(
//                   'Remarks (टिप्पणी)',
//                   style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//                 ),
//               ),
//               // SizedBox(height: 8),
//               Padding(
//                 padding: const EdgeInsets.all(16.0),
//                 child: TextField(
//                   controller: _remarksController,
//                   decoration: InputDecoration(
//                     labelText: 'Add remarks if any (यदि कोई हो तो टिप्पणियाँ जोड़ें)',
//                     border: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                     suffixIcon: IconButton(
//                       icon: Icon(_isListening ? Icons.mic : Icons.mic_none),
//                       onPressed: () {
//                         if (_isListening) {
//                           _stopListening();
//                         } else {
//                           _startListening(_remarksController);
//                         }
//                       },
//                     ),
//                   ),
//                   maxLines: 3,
//                 ),
//               ),
//               SizedBox(height: 16),

//               // Submit Button
//               Center(
//                 child: ElevatedButton(
//                   onPressed: _submitHandover,
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Colors.green,
//                     padding: EdgeInsets.symmetric(horizontal: 40, vertical: 12),
//                   ),
//                   child: Text(
//                     'Submit Handover (हैंडओवर जमा करें)',
//                     style: TextStyle(fontSize: 18, color: Colors.white),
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
