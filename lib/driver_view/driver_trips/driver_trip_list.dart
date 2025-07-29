import 'package:classic_logistics/constants/app_colors.dart';
import 'package:classic_logistics/models/response/deriver_responses/trip_response.dart';
import 'package:classic_logistics/roots/app_routes.dart';
import 'package:classic_logistics/viewmodeles/driver_viewmodels/trip_list_controller.dart';
import 'package:classic_logistics/widget/custom_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TripListScreen extends StatefulWidget {
  @override
  State<TripListScreen> createState() => _TripListScreenState();
}

class _TripListScreenState extends State<TripListScreen> {
  final TripController controller = Get.put(TripController());

  @override
  void initState() {
    super.initState();
    // controller.fetchTrips(); ← Already called in controller.onInit()
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: CustomAppBar(title: 'Trip List\n(यात्रा सूची)'),
        body: RefreshIndicator(
          onRefresh: () async {
            await controller.fetchTrips(); // Make sure this method exists
          },
          child: Obx(() {
            if (controller.isLoading.value) {
              return Center(child: CircularProgressIndicator());
            }

            if (controller.error.value.isNotEmpty) {
              return Center(child: Text(controller.error.value));
            }

            return ListView.builder(
              physics:
                  AlwaysScrollableScrollPhysics(), // ⬅️ Important for swipe
              padding: EdgeInsets.all(16),
              itemCount: controller.trips.length,
              itemBuilder: (context, index) {
                final trip = controller.trips[index];
                return Padding(
                  padding: const EdgeInsets.only(top: 8.0),
                  child: _buildTripCard(trip),
                );
              },
            );
          }),
        ));
  }

  Widget _buildTripCard(TripData trip) {
    return InkWell(
      onTap: () {
        Get.toNamed(AppRoutes.tripdetails, arguments: {'id': trip.id});
      },
      child: Card(
        margin: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        elevation: 1,
        child: Padding(
          padding: EdgeInsets.all(12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                decoration: BoxDecoration(
                  color: Color(0xFF2D3C63).withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                padding: EdgeInsets.all(10),
                child: Icon(Icons.local_gas_station,
                    color: Color(0xFF2D3C63), size: 28),
              ),
              SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "${trip.order?.source} to ${trip.order?.destination}",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF2D3C63),
                      ),
                    ),
                    SizedBox(height: 4),
                    // 🛠️ Fix this line (was using static `Order.date`)
                    Text("Date: ${trip.order?.date ?? 'N/A'}",
                        style:
                            TextStyle(fontSize: 14, color: Colors.grey[700])),
                    Text(
                      "Status: ${trip.order?.status}",
                      style: TextStyle(
                        fontSize: 14,
                        color: _getStatusColor(trip.order!.status),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 19.0),
                child: Icon(Icons.arrow_forward_ios,
                    color: AppColors.appbarcolor, size: 18),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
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
