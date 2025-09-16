import 'package:classic_logistics/constants/app_colors.dart';
import 'package:classic_logistics/viewmodeles/supervisor_viewmodels/order_list_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class UpdateOrderScreen extends StatefulWidget {
  @override
  State<UpdateOrderScreen> createState() => _UpdateOrderScreenState();
}

class _UpdateOrderScreenState extends State<UpdateOrderScreen> {
  final OrderController orderController = Get.find<OrderController>();
  final _formKey = GlobalKey<FormState>();
  String? selectedStatus;
  final List<String> statusOptions = ['Pending', 'Completed', 'Cancelled'];

  @override
  Widget build(BuildContext context) {
    final String orderId = Get.arguments['orderId'];
    final order = orderController.orders.firstWhereOrNull(
        (order) => order.id.toString() == orderId);

    if (order == null) {
      return Scaffold(
        appBar: AppBar(
          title: Text("Update Order"),
          backgroundColor: AppColors.appbarcolor,
        ),
        body: Center(child: Text("Order not found")),
      );
    }

    return Scaffold(
      appBar: AppBar(
        iconTheme: IconThemeData(color: AppColors.white),
        title: Text("Update Order Status", style: TextStyle(color: AppColors.white),),
        backgroundColor: AppColors.appbarcolor,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Order No: ${order.orderNo}",
                  style: TextStyle(
                      fontSize: 18, fontWeight: FontWeight.bold)),
              SizedBox(height: 20),
              DropdownButtonFormField<String>(
                value: selectedStatus,
                decoration: InputDecoration(
                  labelText: 'Update Status',
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
                items: statusOptions.map((status) {
                  return DropdownMenuItem<String>(
                    value: status,
                    child: Text(status),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() => selectedStatus = value);
                },
                validator: (value) =>
                    value == null ? 'Please select a status' : null,
              ),
              SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.symmetric(vertical: 16),
                    backgroundColor: AppColors.appbarcolor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text("Update Status",
                      style: TextStyle(color: Colors.white)),
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      // TODO: call order update API here
                      Get.back();
                      Get.snackbar("Success", "Order status updated to $selectedStatus",
                          backgroundColor: Colors.green.withOpacity(0.7),
                          colorText: Colors.white);
                    }
                  },
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
