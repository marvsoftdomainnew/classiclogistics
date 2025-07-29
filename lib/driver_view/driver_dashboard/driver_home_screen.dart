import 'package:classic_logistics/constants/app_colors.dart';
import 'package:classic_logistics/roots/app_routes.dart';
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

            // ✅ Take top 3 trips only
            List limitedTrips = _tripController.trips.take(3).toList();

            return RefreshIndicator(
              onRefresh: () async {
                await _tripController
                    .fetchTrips(); // make sure this exists in your controller
                await _tripStatController
                    .fetchTotalAndCompletedTrips(); // optionally refresh stats too
                await _profileController
                    .fetchProfile(); // optionally refresh profile
              },
              child: SingleChildScrollView(
                physics:
                    AlwaysScrollableScrollPhysics(), // required for RefreshIndicator
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildDriverOfTheMonthSection(),
                    SizedBox(height: 16),
                    Text(
                      'Welcome (स्वागत है) \n${_profileController.profileData.value?.name ?? ''}',
                      style:
                          TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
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
                      'Upcoming Trips\n(आगामी यात्राएँ)',
                      style:
                          TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 8),
                    _buildShipmentList(limitedTrips),
                    SizedBox(height: 46),
                  ],
                ),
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

  Widget _buildShipmentList(List tripList) {
    if (tripList.isEmpty) {
      return Padding(
        padding: const EdgeInsets.all(8.0),
        child: Center(child: Text("No trips found.")),
      );
    }

    return Column(
      children: List.generate(tripList.length, (index) {
        final trip = tripList[index];

        return InkWell(
          onTap: () {
            Get.toNamed(AppRoutes.tripdetails, arguments: {'id': trip.id});
          },
          child: Card(
            margin: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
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
                          "${trip.order?.source ?? 'N/A'} to ${trip.order?.destination ?? 'N/A'}",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF2D3C63),
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          "Date: ${trip.order?.date ?? 'N/A'}",
                          style:
                              TextStyle(fontSize: 14, color: Colors.grey[700]),
                        ),
                        Text(
                          "Status: ${trip.order.status ?? 'N/A'}",
                          style: TextStyle(
                            fontSize: 14,
                            color: _getStatusColor(trip.order.status),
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
      }),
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
