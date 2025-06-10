// import 'package:classic_logistics/constants/app_colors.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';

// class TripDetailsScreen extends StatelessWidget {
//   const TripDetailsScreen({Key? key}) : super(key: key);

//   Color _getStatusColor(String status) {
//     switch (status.toLowerCase()) {
//       case 'completed':
//         return Colors.green;
//       case 'ongoing':
//         return Colors.orange;
//       case 'scheduled':
//         return Colors.blue;
//       case 'cancelled':
//         return Colors.red;
//       default:
//         return Colors.grey;
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final args = Get.arguments as Map<String, dynamic>;
//     final String tripid = args['id'];
//     final String destination = args['destination'];
//     final String date = args['date'];
//     final String status = args['status'];

//     return Scaffold(
//       appBar: AppBar(
//         title: Text(
//           '$destination - $date',
//           style: const TextStyle(
//               color: AppColors.white, fontWeight: FontWeight.bold),
//         ),
//         backgroundColor: const Color(0xFF2D3C63),
//         iconTheme: const IconThemeData(color: AppColors.white),
//         elevation: 0,
//       ),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             _buildInfoCard(
//               title: 'Trip Information',
//               children: [
//                 _buildDetailRow('Trip ID', tripid),
//                 _buildDetailRow('Status', status,
//                     color: _getStatusColor(status)),
//               ],
//             ),
//             const SizedBox(height: 16),
//             _buildInfoCard(
//               title: 'Driver & Vehicle',
//               children: [
//                 _buildDetailRow('Driver Name', 'Aman Kumar'),
//                 _buildDetailRow('Vehicle No.', 'MH12AB1234'),
//               ],
//             ),
//             const SizedBox(height: 16),
//             _buildInfoCard(
//               title: 'Route',
//               children: [
//                 _buildDetailRow('Pickup', 'Andheri, Mumbai'),
//                 _buildDetailRow('Drop', 'Connaught Place, Delhi'),
//               ],
//             ),
//             const SizedBox(height: 16),
//             _buildInfoCard(
//               title: 'Notes',
//               children: [
//                 const Text(
//                   "Cargo is fragile. Handle with care. ETA is approximately 8 hours.",
//                   style: TextStyle(fontSize: 15, height: 1.4),
//                 )
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildInfoCard({
//     required String title,
//     required List<Widget> children,
//   }) {
//     return Card(
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
//       elevation: 3,
//       child: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
//           Text(
//             title,
//             style: const TextStyle(
//                 fontSize: 18,
//                 fontWeight: FontWeight.bold,
//                 color: Color(0xFF2D3C63)),
//           ),
//           const SizedBox(height: 12),
//           ...children
//         ]),
//       ),
//     );
//   }

//   Widget _buildDetailRow(String label, String value, {Color? color}) {
//     return Padding(
//       padding: const EdgeInsets.only(bottom: 8),
//       child: Row(
//         children: [
//           Expanded(
//               flex: 2,
//               child: Text(
//                 "$label:",
//                 style:
//                     const TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
//               )),
//           Expanded(
//               flex: 3,
//               child: Text(
//                 value,
//                 style: TextStyle(fontSize: 15, color: color ?? Colors.black87),
//               )),
//         ],
//       ),
//     );
//   }
// }
import 'package:classic_logistics/viewmodeles/driver_viewmodels/trip_details_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:classic_logistics/constants/app_colors.dart';

class TripDetailsScreen extends StatelessWidget {
  final TripDetailsController controller = Get.put(TripDetailsController());

  @override
  Widget build(BuildContext context) {
    final int vehicleId = int.tryParse(Get.arguments['id'].toString()) ?? -1;

    if (vehicleId != -1) {
      controller.fetchTripDetails(vehicleId);
    }

    return Scaffold(
      appBar: AppBar(
        title: Text("${controller.trip.value?.currentOdometer}", style: TextStyle(color: Colors.white)),
        backgroundColor: AppColors.appbarcolor,
        iconTheme: IconThemeData(color: Colors.white),
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return Center(child: CircularProgressIndicator());
        } else if (controller.error.isNotEmpty) {
          return Center(child: Text(controller.error.value));
        } else if (controller.trip.value == null) {
          return Center(child: Text("Trip not found."));
        } else {
          final trip = controller.trip.value!;
          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Trip ID: ${trip.id}",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                SizedBox(height: 10),
            Text(trip?.status ?? 'Unknown',

                    style: TextStyle(fontSize: 16, color: _getStatusColor(trip.status))),
                SizedBox(height: 8),
                Text("Date: ${trip.createdAt}",
                    style: TextStyle(fontSize: 16, color: Colors.grey)),
              ],
            ),
          );
        }
      }),
    );
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'completed':
        return Colors.green;
      case 'ongoing':
        return Colors.orange;
      case 'scheduled':
        return Colors.blue;
      case 'cancelled':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }
}
