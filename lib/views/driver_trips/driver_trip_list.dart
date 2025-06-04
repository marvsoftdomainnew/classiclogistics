import 'package:classic_logistics/constants/app_colors.dart';
import 'package:classic_logistics/driver_viewmodels/trip_list_controller.dart';
import 'package:classic_logistics/roots/app_routes.dart';
import 'package:classic_logistics/views/driver_trips/trip_details_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TripListScreen extends StatelessWidget {
  final TripListController controller = Get.put(TripListController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Trip List",
          style: TextStyle(color: AppColors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: AppColors.appbarcolor,
      ),
      body: Obx(() {
        return ListView.builder(
          itemCount: controller.tripList.length,
          itemBuilder: (context, index) {
            final trip = controller.tripList[index];
            return InkWell(
              onTap: () {
                Get.toNamed(AppRoutes.tripdetails, arguments: {
                  'id': trip.id,
                  'destination': trip.destination,
                  'date': trip.date,
                  'status': trip.status,
                });
              },
              child: Card(
                margin: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                elevation: 3,
                child: Padding(
                  padding: EdgeInsets.all(12),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Left Icon
                      Container(
                        decoration: BoxDecoration(
                          color: Color(0xFF2D3C63).withOpacity(0.1),
                          shape: BoxShape.circle,
                        ),
                        padding: EdgeInsets.all(10),
                        child: Icon(Icons.location_on,
                            color: Color(0xFF2D3C63), size: 28),
                      ),

                      SizedBox(width: 16),

                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              trip.destination,
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF2D3C63),
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              "Date: ${trip.date}",
                              style: TextStyle(
                                  fontSize: 14, color: Colors.grey[700]),
                            ),
                            Text(
                              "Status: ${trip.status}",
                              style: TextStyle(
                                fontSize: 14,
                                color: _getStatusColor(trip.status),
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),

                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 19.0),
                        child: Column(
                          // mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            InkWell(
                              onTap: () {},
                              child: Icon(
                                Icons.arrow_forward_ios,
                                color: AppColors.appbarcolor,
                                size: 18,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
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
