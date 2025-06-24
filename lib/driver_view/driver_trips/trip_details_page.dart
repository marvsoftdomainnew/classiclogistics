import 'package:classic_logistics/constants/app_colors.dart';
import 'package:classic_logistics/models/response/deriver_responses/trip_response.dart';
import 'package:classic_logistics/viewmodeles/driver_viewmodels/trip_list_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TripDetailsScreen extends StatelessWidget {
  final TripController tripController = Get.find<TripController>();

  @override
  Widget build(BuildContext context) {
    final String tripId = Get.arguments['id'];

    final TripData? trip = tripController.trips.firstWhereOrNull(
      (t) => t.id.toString() == tripId,
    );

    return Scaffold(
      appBar: AppBar(
        title: Text("Trip Summary",
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: AppColors.appbarcolor,
        iconTheme: IconThemeData(color: Colors.white),
        elevation: 0,
        centerTitle: true,
      ),
      body: trip == null
          ? Center(child: Text("Trip not found."))
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  children: [
                    _headerSection(trip),
                    const Divider(height: 32),
                    _infoTile(Icons.receipt, "Trip ID", trip.id),
                    _infoTile(Icons.assignment, "Order ID", trip.orderId),
                    _infoTile(
                        Icons.directions_car, "Vehicle ID", trip.vehicleId),
                    _infoTile(Icons.person, "Driver ID", trip.driverId),
                    // _infoTile(Icons.local_gas_station, "Current Fuel",
                    //     "${trip.currentFuel} L"),
                    // _infoTile(Icons.speed, "Current Mileage",
                    //     "${trip.currentMileage} km/l"),
                    // _infoTile(Icons.av_timer, "Current Odometer",
                    //     "${trip.currentOdometer} km"),
                    _infoTile(Icons.info_outline, "Status", trip.status,
                        valueColor: _getStatusColor(trip.status)),
                    _infoTile(Icons.date_range, "Created At", trip.createdAt),
                    _infoTile(Icons.update, "Updated At", trip.updatedAt),
                  ],
                ),
              ),
            ),
    );
  }

  Widget _headerSection(TripData trip) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Text(
        //   "Trip Summary",
        //   style: TextStyle(
        //     fontSize: 22,
        //     fontWeight: FontWeight.bold,
        //     color: AppColors.appbarcolor,
        //   ),
        // ),
        // SizedBox(height: 8),
        Text(
          "Details of your assigned trip",
          style: TextStyle(fontSize: 16, color: Colors.grey[700]),
        ),
      ],
    );
  }

  Widget _infoTile(IconData icon, String title, String value,
      {Color? valueColor}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: AppColors.appbarcolor, size: 22),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                        color: Colors.grey[600])),
                SizedBox(height: 4),
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 16,
                    color: valueColor ?? Colors.black87,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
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
