// import 'package:flutter/material.dart';
// import 'package:google_maps_flutter/google_maps_flutter.dart';
// import 'package:geolocator/geolocator.dart';
// import 'package:geocoding/geocoding.dart';
// import 'package:image_picker/image_picker.dart';
// import 'dart:io';

// class CurrentLocationPage extends StatefulWidget {
//   @override
//   _CurrentLocationPageState createState() => _CurrentLocationPageState();
// }

// class _CurrentLocationPageState extends State<CurrentLocationPage> {
//   GoogleMapController? _mapController;
//   LatLng? _currentLatLng;
//   String? _currentAddress;
//   File? _capturedPhoto;
//   final TextEditingController _addressController = TextEditingController();

//   Future<void> _getCurrentLocation() async {
//     try {
//       // Check permissions
//       LocationPermission permission = await Geolocator.checkPermission();
//       if (permission == LocationPermission.denied) {
//         permission = await Geolocator.requestPermission();
//         if (permission == LocationPermission.deniedForever) {
//           throw Exception("Location permissions are permanently denied.");
//         }
//       }

//       // Get the current location
//       Position position = await Geolocator.getCurrentPosition(
//         desiredAccuracy: LocationAccuracy.high,
//       );

//       // Update the state with the current location
//       setState(() {
//         _currentLatLng = LatLng(position.latitude, position.longitude);
//       });

//       // Get the address from the latitude and longitude
//       List<Placemark> placemarks = await placemarkFromCoordinates(
//         position.latitude,
//         position.longitude,
//       );
//       if (placemarks.isNotEmpty) {
//         Placemark place = placemarks[0];
//         String address =
//             "${place.name}, ${place.locality}, ${place.administrativeArea}, ${place.country}";
//         setState(() {
//           _currentAddress = address;
//           _addressController.text = address;
//         });
//       }
//     } catch (e) {
//       print("Error fetching location: $e");
//     }
//   }

//   Future<void> _capturePhoto() async {
//     final ImagePicker picker = ImagePicker();
//     final XFile? photo = await picker.pickImage(source: ImageSource.camera);
//     if (photo != null) {
//       setState(() {
//         _capturedPhoto = File(photo.path);
//       });
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         iconTheme: IconThemeData(
//           color: Colors.white
//         ),
//         backgroundColor: Color.fromRGBO(45, 60, 99,2),
//         title: Text("User Current Location",style: TextStyle(color: Colors.white),),
//       ),
//       body: Column(
//         children: [
//           // Button to fetch location
//           Center(
//             child: ElevatedButton(
//               style: ElevatedButton.styleFrom(
//                   backgroundColor: Colors.green
//               ),
//               onPressed: () async {
//                 await _getCurrentLocation();
//               },
//               child: Text("Enter your current location",style: TextStyle(color: Colors.white),),
//             ),
//           ),
//           SizedBox(
//             height: 10,
//           ),
//           // Text field for current location
//           Center(
//             child: SizedBox(
//               width: 400,
//               child: TextFormField(
//                 controller: _addressController,
//                 readOnly: true,
//                 decoration: InputDecoration(
//                   hintText: "Your current location will appear here",
//                   border: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                 ),
//               ),
//             ),
//           ),
//           SizedBox(
//             height: 20,
//           ),

//           // Button to mark attendance and capture photo
//           _currentLatLng != null
//               ? ElevatedButton(
//             style: ElevatedButton.styleFrom(
//               backgroundColor: Colors.green
//             ),
//             onPressed: () async {
//               await _capturePhoto();
//             },
//             child: Text("Mark Attendance & Capture Photo",style: TextStyle(color: Colors.white),),
//           )
//               : Container(),

//           // Display captured photo
//           _capturedPhoto != null
//               ? Column(
//             children: [
//               SizedBox(height: 10),
//               Stack(
//                 children: [
//                   Image.file(
//                     _capturedPhoto!,
//                     height: 200,
//                     width: 200,
//                     fit: BoxFit.cover,
//                   ),
//                   Positioned(
//                     top: 5,
//                     right: 5,
//                     child: GestureDetector(
//                       onTap: () {
//                         setState(() {
//                           _capturedPhoto = null;
//                         });
//                       },
//                       child: CircleAvatar(
//                         backgroundColor: Colors.red,
//                         child: Icon(Icons.close, color: Colors.white),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ],
//           )
//               : Container(),

//           SizedBox(
//             height: 20,
//           ),
//           // Map at the bottom
//           SizedBox(
//             height: 250, // Height of the map
//             width: 350,
//             child: _currentLatLng == null
//                 ? Center(child: Text("Map will appear here"))
//                 : GoogleMap(
//               onMapCreated: (controller) {
//                 _mapController = controller;
//               },
//               initialCameraPosition: CameraPosition(
//                 target: _currentLatLng!,
//                 zoom: 15,
//               ),
//               markers: {
//                 Marker(
//                   markerId: MarkerId("current_location"),
//                   position: _currentLatLng!,
//                 ),
//               },
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
