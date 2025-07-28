// import 'package:classic_logistics/viewmodeles/driver_viewmodels/profile_controller.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';

// import '../../widget/custom_app_bar.dart';

// class DriverHomeScreen extends StatefulWidget {
//   @override
//   _DriverHomeScreenState createState() => _DriverHomeScreenState();
// }

// class _DriverHomeScreenState extends State<DriverHomeScreen> {
//   final ProfileController _controller = Get.put(ProfileController());

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       // drawer: Menupage(),
//       appBar: CustomAppBar(
//         title: 'Logistics Dashboard \n (लॉजिस्टिक्स डैशबोर्ड)',
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: SingleChildScrollView(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               // Driver of the Month Section
//               _buildDriverOfTheMonthSection(),

//               const SizedBox(height: 16),

//               // Welcome Section
//               Obx(() {
//                 final profile = _controller.profileData.value;
//                 return Text(
//                   'Welcome (स्वागत है) \n${profile?.name ?? ''}',
//                   style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
//                 );
//               }),

//               const SizedBox(height: 16),

//               // KPIs Section
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   _buildKpiCard('Total Trips\n(कुल यात्राएँ)', '120', Colors.blue),
//                   _buildKpiCard('Completed Trips\n(पूरी की गई यात्राएँ)', '95', Colors.green),
//                 ],
//               ),
//               // Row(
//               //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               //   children: [
//               //     _buildKpiCard('Tata', '10 Fleet', Colors.yellowAccent),
//               //     _buildKpiCard('Fuel', '10%', Colors.red),
//               //   ],
//               // ),
//               const SizedBox(height: 16),

//               // Shipment Summary
//               Text(
//                 'Recent Shipments',
//                 style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
//               ),
//               const SizedBox(height: 8),
//               _buildShipmentList(),
//                SizedBox(height: 46),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   // Driver of the Month Widget
//   Widget _buildDriverOfTheMonthSection() {
//     return Card(
//       elevation: 4,
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//       color: Colors.amber[50],
//       child: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Row(
//           children: [
//             CircleAvatar(
//               radius: 30,
//               backgroundColor: Colors.orange,
//               child: Icon(
//                 Icons.star,
//                 color: Colors.white,
//                 size: 30,
//               ),
//             ),
//             const SizedBox(width: 16),
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     'Driver of the Month (विजेता)',
//                     style: TextStyle(
//                       fontSize: 20,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.black87,
//                     ),
//                   ),
//                   const SizedBox(height: 4),
//                   Obx(() {
//                     final profile = _controller.profileData.value;
//                     return Text(
//                       'Congratulations ${profile?.name ?? ''} ! You earned a bonus of ₹5,000.',
//                       style: TextStyle(fontSize: 16, color: Colors.black54),
//                     );
//                   }),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   // KPI Card Widget
//   Widget _buildKpiCard(String title, String value, Color color) {
//     return Expanded(
//       child: Card(
//         color: color.withOpacity(0.1),
//         child: Padding(
//           padding: const EdgeInsets.all(12.0),
//           child: Column(
//             children: [
//               Text(
//                 value,
//                 style: TextStyle(
//                     fontSize: 24, fontWeight: FontWeight.bold, color: color),
//               ),
//               Text(
//                 title,
//                 style: TextStyle(fontSize: 16, color: Colors.black87),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   // Shipment List Widget
//   Widget _buildShipmentList() {
//     return Column(
//       children: List.generate(
//         5,
//         (index) => Card(
//           child: ListTile(
//             leading: CircleAvatar(
//               backgroundColor: index % 2 == 0 ? Colors.green : Colors.orange,
//               child: Icon(Icons.local_shipping, color: Colors.white),
//             ),
//             title: Text('Shipment #${index + 1}'),
//             subtitle: Text(index % 2 == 0 ? 'Delivered' : 'In Progress'),
//             trailing: Icon(Icons.chevron_right),
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'package:classic_logistics/viewmodeles/driver_viewmodels/total_and_completed_trip_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:classic_logistics/viewmodeles/driver_viewmodels/profile_controller.dart';
import 'package:classic_logistics/viewmodeles/driver_viewmodels/trip_list_controller.dart';
import '../../widget/custom_app_bar.dart';

class DriverHomeScreen extends StatefulWidget {
  @override
  _DriverHomeScreenState createState() => _DriverHomeScreenState();
}

class _DriverHomeScreenState extends State<DriverHomeScreen> {
  final ProfileController _profileController = Get.put(ProfileController());
  final TripController _tripController = Get.put(TripController());
  final TotalAndCompletedTripController _tripStatController =
      Get.put(TotalAndCompletedTripController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Logistics Dashboard \n (लॉजिस्टिक्स डैशबोर्ड)',
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Obx(() {
            if (_tripController.isLoading.value) {
              return Center(child: CircularProgressIndicator());
            }

            if (_tripController.error.isNotEmpty) {
              return Center(child: Text(_tripController.error.value));
            }

            DateTime now = DateTime.now();
            List sortedTrips = _tripController.trips.where((trip) {
              final date = DateTime.tryParse(trip.createdAt ?? '');
              return date != null && date.isAfter(now);
            }).toList()
              ..sort((a, b) => DateTime.parse(a.createdAt!)
                  .compareTo(DateTime.parse(b.tripDate!)));

            List limitedTrips = sortedTrips.take(3).toList();

            return SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildDriverOfTheMonthSection(),
                  SizedBox(height: 16),
                  Text(
                    'Welcome (स्वागत है) \n${_profileController.profileData.value?.name ?? ''}',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 16),
                  Obx(() => Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _buildKpiCard(
                            'Total Trips\n(कुल यात्राएँ)',
                            _tripStatController.totalTrips.toString(),
                            Colors.blue,
                          ),
                          _buildKpiCard(
                            'Completed Trips\n(पूरी की गई यात्राएँ)',
                            _tripStatController.completedTrips.toString(),
                            Colors.green,
                          ),
                        ],
                      )),
                  SizedBox(height: 16),
                  Text(
                    'Upcoming Trips',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 8),
                  _buildShipmentList(limitedTrips),
                  SizedBox(height: 46),
                ],
              ),
            );
          }),
        ),
      ),
    );
  }

  Widget _buildDriverOfTheMonthSection() {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      color: Colors.amber[50],
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            CircleAvatar(
              radius: 30,
              backgroundColor: Colors.orange,
              child: Icon(Icons.star, color: Colors.white, size: 30),
            ),
            SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Driver of the Month (विजेता)',
                      style:
                          TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  SizedBox(height: 4),
                  Text(
                    'Congratulations ${_profileController.profileData.value?.name ?? ''} ! You earned a bonus of ₹5,000.',
                    style: TextStyle(fontSize: 16, color: Colors.black54),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildKpiCard(String title, String value, Color color) {
    return Expanded(
      child: Card(
        color: color.withOpacity(0.1),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            children: [
              Text(value,
                  style: TextStyle(
                      fontSize: 24, fontWeight: FontWeight.bold, color: color)),
              Text(title,
                  style: TextStyle(fontSize: 16, color: Colors.black87)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildShipmentList(List trips) {
    if (trips.isEmpty) {
      return Padding(
        padding: const EdgeInsets.all(8.0),
        child: Center(child: Text("No upcoming trips found.")),
      );
    }

    return Column(
      children: List.generate(
        trips.length,
        (index) {
          final trip = trips[index];
          return Card(
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: Colors.orange,
                child: Icon(Icons.local_shipping, color: Colors.white),
              ),
              title: Text("Trip to ${trip.destination ?? ''}"),
              subtitle: Text("Date: ${trip.tripDate ?? ''}"),
              trailing: Icon(Icons.chevron_right),
            ),
          );
        },
      ),
    );
  }
}
