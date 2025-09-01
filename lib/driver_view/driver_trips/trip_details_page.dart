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
        title: const Text(
          "Trip Summary",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: AppColors.appbarcolor,
        iconTheme: const IconThemeData(color: Colors.white),
        centerTitle: true,
        elevation: 0,
      ),
      body: trip == null
          ? const Center(child: Text("Trip not found."))
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  _sectionTitle("📦 Order Details"),
                  _infoCard([
                    _infoRow(Icons.description, "Order Date",
                        trip.order?.date ?? "N/A"),
                    _infoRow(Icons.location_on, "From → To",
                        "${trip.order?.source} → ${trip.order?.destination}"),
                    _infoRow(Icons.route, "Distance: ", "${trip.order?.distance} KM" ?? "N/A")
                  ]),
                  const SizedBox(height: 20),
                  _sectionTitle("📌 Status"),
                  _infoCard([
                    _infoRow(
                      Icons.info_outline,
                      "Status",
                      trip.order?.status ?? "N/A", // fallback for nullable
                      color:
                          _getStatusColor(trip.order?.status), // nullable safe
                    ),
                  ]),
                  const SizedBox(height: 20),
                  _sectionTitle("👨‍✈️ Driver Details"),
                  _infoCard([
                    _infoRow(Icons.person, "Driver Name",
                        trip.driver?.name ?? "N/A"),
                    _infoRow(
                        Icons.phone, "Contact", trip.driver?.mobile ?? "N/A"),
                    _infoRow(Icons.email, "Email", trip.driver?.email ?? "N/A"),
                  ]),
                ],
              ),
            ),
    );
  }

  Widget _sectionTitle(String title) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        title,
        style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: AppColors.appbarcolor),
      ),
    );
  }

  Widget _infoCard(List<Widget> children) {
    return Container(
      margin: const EdgeInsets.only(top: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 2))
        ],
      ),
      child: Column(children: children),
    );
  }

  Widget _infoRow(IconData icon, String title, String value, {Color? color}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: AppColors.appbarcolor, size: 22),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: Colors.grey[600])),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 15.5,
                    fontWeight: FontWeight.w500,
                    color: color ?? Colors.black,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Color _getStatusColor(String? status) {
    switch (status?.toLowerCase() ?? '') {
      // handle null safely
      case 'completed':
        return Colors.green;
      case 'onboarded':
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
