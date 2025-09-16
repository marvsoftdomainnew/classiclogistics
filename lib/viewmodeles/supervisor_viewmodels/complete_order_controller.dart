import 'package:classic_logistics/repository/supervisor%20repo/complete_order_repo.dart';
import 'package:classic_logistics/roots/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CompleteOrderController extends GetxController {
  final _repo = UpdateOrderStatusRepo();

  final isLoading = false.obs;
  final message = ''.obs;

 Future<void> updateStatus(String orderId) async {
  try {
    isLoading.value = true;

    final response = await _repo.updateOrderStatus(orderId);
    message.value = response.message;

    _showSnackbar(
      title: response.status ? "Success" : "Failed",
      message: response.message,
      color: response.status ? Colors.green : Colors.red,
    );

    if (response.status) {
      await Future.delayed(Duration(seconds: 1));
  Get.until((route) => route.settings.name == AppRoutes.supervisorOrderlist);
    }

  } catch (e) {
    _showSnackbar(
      title: "Error",
      message: "Something went wrong",
      color: Colors.red,
    );
  } finally {
    isLoading.value = false;
  }
}

  void _showSnackbar({
    required String title,
    required String message,
    required Color color,
  }) {
    Get.snackbar(
      title,
      message,
      backgroundColor: color,
      colorText: Colors.white,
      snackPosition: SnackPosition.BOTTOM,
      margin: const EdgeInsets.all(12),
      duration: const Duration(seconds: 2),
    );
  }
}
