
import 'package:classic_logistics/constants/app_colors.dart';
import 'package:classic_logistics/models/response/supervisor_responses/order_response.dart';
import 'package:classic_logistics/supervisor/supervisor_views/supervisor_create_order.dart';
import 'package:classic_logistics/viewmodeles/supervisor_viewmodels/complete_order_controller.dart';
import 'package:classic_logistics/viewmodeles/supervisor_viewmodels/order_list_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SuperVisorOrderDetailsScreen extends StatefulWidget {
  @override
  State<SuperVisorOrderDetailsScreen> createState() =>
      _SuperVisorOrderDetailsScreenState();
}

class _SuperVisorOrderDetailsScreenState
    extends State<SuperVisorOrderDetailsScreen> {
  final OrderController orderController = Get.find<OrderController>();

  @override
  Widget build(BuildContext context) {
    final String orderID = Get.arguments['id'];
    final OrderData? order = orderController.orders.firstWhereOrNull(
      (o) => o.id.toString() == orderID,
    );

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Order Details",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: AppColors.appbarcolor,
        iconTheme: IconThemeData(color: Colors.white),
        centerTitle: true,
        elevation: 0,
      ),
      body: SafeArea(
        child: order == null
            ? Center(child: Text("Order not found."))
            : SingleChildScrollView(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    _headerSection(order),
                    const Divider(height: 32),
                    _infoTile(Icons.receipt, "Order ID", order.id.toString()),
                    _infoTile(
                        Icons.confirmation_number, "Order No", order.orderNo),
                    _infoTile(Icons.person, "Vendor ID", order.vendorId),
                    _infoTile(
                        Icons.person_outline, "Employee ID", order.employeeId),
                    _infoTile(Icons.date_range, "Date", order.date),
                    _infoTile(Icons.location_on, "Source", order.source),
                    _infoTile(Icons.flag, "Destination", order.destination),
                    _infoTile(Icons.map, "Distance", "${order.distance} km"),
                    _infoTile(Icons.attach_money, "Cost", "₹${order.cost}"),
                    _infoTile(Icons.money, "Advance Amount",
                        "₹${order.advanceAmount}"),
                    _infoTile(Icons.directions_car, "No. of Vehicles",
                        "${order.noOfVehicles}"),
                    _infoTile(Icons.info_outline, "Status", order.status,
                        valueColor: _getStatusColor(order.status)),
                    _infoTile(Icons.access_time, "Created At", order.createdAt),
                    _infoTile(Icons.update, "Updated At", order.updatedAt),
                  ],
                ),
              ),
      ),
      floatingActionButton: order == null
          ? null
          : SizedBox(
              height: 38,
              child: FloatingActionButton.extended(
                backgroundColor: AppColors.appbarcolor,
                onPressed: () async {
                  final CompleteOrderController statusController =
                      Get.put(CompleteOrderController());
                  await statusController.updateStatus(order.id.toString());
                },
                label: Text(
                  "Update Status",
                  style: TextStyle(fontSize: 12),
                ),
                extendedPadding:
                    EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
            ),
    );
  }

  Widget _headerSection(OrderData order) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "Details of the assigned order",
              style: TextStyle(fontSize: 16, color: Colors.grey[700]),
            ),
            ElevatedButton.icon(
              onPressed: () {
                Get.to(() => SupervisorCreateOrder(
                      isEditMode: true,
                      existingOrder: order,
                    ));
              },
              icon: Icon(Icons.edit, size: 18),
              label: Text("Edit Order"),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.appbarcolor,
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                textStyle: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(25),
                ),
              ),
            )
          ],
        )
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
      case 'pending':
        return Colors.orange;
      case 'cancelled':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }
}
