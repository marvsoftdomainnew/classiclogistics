import 'package:classic_logistics/constants/app_colors.dart';
import 'package:classic_logistics/models/response/supervisor_responses/order_detail_response.dart';
import 'package:classic_logistics/supervisor/supervisor_views/supervisor_create_order.dart';
import 'package:classic_logistics/viewmodeles/supervisor_viewmodels/complete_order_controller.dart';
import 'package:classic_logistics/viewmodeles/supervisor_viewmodels/order_detail_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SuperVisorOrderDetailsScreen extends StatefulWidget {
  @override
  State<SuperVisorOrderDetailsScreen> createState() =>
      _SuperVisorOrderDetailsScreenState();
}

class _SuperVisorOrderDetailsScreenState
    extends State<SuperVisorOrderDetailsScreen> {
  final OrderDetailController detailController =
      Get.put(OrderDetailController());

  @override
  void initState() {
    super.initState();
    final String? orderId =
        Get.arguments != null ? Get.arguments['id'] as String? : null;
    if (orderId != null) {
      detailController.fetchOrderDetail(orderId);
    }
  }

  @override
  Widget build(BuildContext context) {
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
        child: Obx(() {
          if (detailController.isLoading.value) {
            return Center(child: CircularProgressIndicator());
          }

          if (detailController.errorMessage.isNotEmpty) {
            return Center(
              child: Text(
                detailController.errorMessage.value,
                style: TextStyle(fontSize: 16, color: Colors.red),
              ),
            );
          }

          final OrderData? order = detailController.orderDetail.value?.data;
          if (order == null) {
            return Center(
              child: Text(
                "Order not found.",
                style: TextStyle(fontSize: 16, color: Colors.grey[700]),
              ),
            );
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                _headerSection(order),
                SizedBox(height: 20),
                _infoCard("Order Info", [
                  _infoRow("Order ID", order.id),
                  _infoRow("Order No", order.orderNo),
                  _infoRow("Date", order.date),
                  _infoRow("Source", order.source),
                  _infoRow("Destination", order.destination),
                  _infoRow("Distance", "${order.distance} km"),
                  _infoRow("Cost", "₹${order.cost}"),
                  _infoRow("Advance Amount", "₹${order.advanceAmount}"),
                  _infoRow("Status", order.status,
                      isBadge: true, badgeColor: _getStatusColor(order.status)),
                  _infoRow("Created At", order.createdAt),
                  _infoRow("Updated At", order.updatedAt),
                ]),
                SizedBox(height: 20),
                if (order.vendor != null)
                  _infoCard("Vendor Info", [
                    _infoRow("Name", order.vendor?.legalName ?? "N/A"),
                    _infoRow(
                        "Contact Person", order.vendor?.contactPerson ?? "N/A"),
                    _infoRow("Mobile", order.vendor?.mobile ?? "N/A"),
                    _infoRow("Email", order.vendor?.email ?? "N/A"),
                    _infoRow("GST", order.vendor?.gst ?? "N/A"),
                    _infoRow("Address", order.vendor?.address ?? "N/A"),
                  ]),
                SizedBox(height: 20),
                if (order.vehicleOnboarding.isNotEmpty)
                  _infoCard("Vehicle & Driver Info", [
                    ...order.vehicleOnboarding.map((v) => Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _infoRow("Driver Name", v.driverName ?? "N/A"),
                            _infoRow(
                                "Driver Mobile", v.driver?.mobile ?? "N/A"),
                            _infoRow("Vehicle No", v.vehicleNo ?? "N/A"),
                            // _infoRow("Fuel Provided", v.givenFuel ?? "N/A"),
                            // Divider(),
                          ],
                        ))
                  ]),
              ],
            ),
          );
        }),
      ),
      floatingActionButton: Obx(() {
        final OrderData? order = detailController.orderDetail.value?.data;
        if (order == null) return SizedBox.shrink();

        return FloatingActionButton.extended(
          backgroundColor: AppColors.appbarcolor,
          onPressed: () async {
            final CompleteOrderController statusController =
                Get.put(CompleteOrderController());
            await statusController.updateStatus(order.id);
          },
          label: Text(
            "Update Status",
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
          ),
          icon: Icon(Icons.update),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        );
      }),
    );
  }

  Widget _headerSection(OrderData? order) {
    if (order == null) return SizedBox();

    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      shadowColor: Colors.black26,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "Assigned Order Summary",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
            ElevatedButton.icon(
              onPressed: () {
                if (order != null) {
                  // Null check
                  Get.to(() => SupervisorCreateOrder(
                      isEditMode: true,
                      //  existingOrder: order
                       ));
                }
              },
              icon: Icon(Icons.edit, size: 18),
              label: Text("Edit"),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.appbarcolor,
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(25),
                ),
                textStyle: TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _infoCard(String title, List<Widget> children) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      shadowColor: Colors.black12,
      margin: EdgeInsets.only(top: 8),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title,
                style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: AppColors.appbarcolor)),
            Divider(),
            ...children
          ],
        ),
      ),
    );
  }

  Widget _infoRow(String title, String value,
      {bool isBadge = false, Color? badgeColor}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: Text(
              title,
              style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                  color: Colors.grey[600]),
            ),
          ),
          Expanded(
            flex: 5,
            child: isBadge
                ? Container(
                    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: badgeColor?.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      value,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: badgeColor,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  )
                : Text(
                    value,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                      color: Colors.black87,
                    ),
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
