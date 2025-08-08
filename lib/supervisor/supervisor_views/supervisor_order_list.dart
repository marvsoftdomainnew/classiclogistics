import 'package:classic_logistics/constants/app_colors.dart';
import 'package:classic_logistics/models/response/supervisor_responses/order_response.dart';
import 'package:classic_logistics/roots/app_routes.dart';
import 'package:classic_logistics/viewmodeles/supervisor_viewmodels/order_list_controller.dart';
import 'package:classic_logistics/widget/custom_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SupervisorOrderListScreen extends StatefulWidget {
  @override
  _SupervisorOrderListScreenState createState() =>
      _SupervisorOrderListScreenState();
}

class _SupervisorOrderListScreenState extends State<SupervisorOrderListScreen> {
  late OrderController controller;

  @override
  void initState() {
    super.initState();
    controller = Get.put(OrderController());
    controller.fetchOrders(); // initial fetch
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'Order List\n(ऑर्डर सूची)'),
      body: SafeArea(
        child: Obx(() {
          if (controller.isLoading.value) {
            return Center(child: CircularProgressIndicator());
          } else if (controller.error.isNotEmpty) {
            return Center(child: Text(controller.error.value));
          } else if (controller.orders.isEmpty) {
            return Center(child: Text("No orders found."));
          } else {
            return RefreshIndicator(
              onRefresh: () async {
                await controller.fetchOrders(); // Pull to refresh
              },
              child: ListView.builder(
                physics: AlwaysScrollableScrollPhysics(), // Enables swipe
                itemCount: controller.orders.length,
                itemBuilder: (context, index) {
                  final order = controller.orders[index];
                  return Padding(
                    padding: const EdgeInsets.only(top: 8.0),
                    child: _buildOrderCard(order),
                  );
                },
              ),
            );
          }
        }),
      ),
    );
  }

  Widget _buildOrderCard(OrderData order) {
    return InkWell(
      onTap: () async {
        // Navigate to details and wait for return
        await Get.toNamed(AppRoutes.supervisorOrderdetails,
            arguments: {'id': order.id});
        controller.fetchOrders(); // Re-fetch after returning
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
                child: Icon(Icons.delivery_dining,
                    color: Color(0xFF2D3C63), size: 28),
              ),
              SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "${order.source} To ${order.destination}",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF2D3C63),
                      ),
                    ),
                    SizedBox(height: 4),
                    Text("Date: ${order.date}",
                        style:
                            TextStyle(fontSize: 14, color: Colors.grey[700])),
                    Text(
                      "Status: ${order.status}",
                      style: TextStyle(
                        fontSize: 14,
                        color: _getStatusColor(order.status),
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
