import 'package:get/get.dart';
import 'package:classic_logistics/models/request/supervisor_requests/supervisor_create_order_request.dart';
import 'package:classic_logistics/models/response/supervisor_responses/create_order_response.dart';
import 'package:classic_logistics/repository/supervisor%20repo/create_order_repo.dart';
import 'package:classic_logistics/utils/util.dart'; // Optional for toast/snackbar

class CreateOrderController extends GetxController {
  final CreateOrderRepo _repo = CreateOrderRepo();

  var isLoading = false.obs;
  var orderData = Rxn<CreateOrderData>();
  var errorMessage = ''.obs;

  /// Call this to create a new order
  Future<void> createOrder(CreateOrderRequest request) async {
    isLoading.value = true;
    errorMessage.value = '';
    try {
      final data = await _repo.createOrder(request);
      orderData.value = data;

      // Optional: Show success toast or snackbar
      // SnackbarUtil("Order created successfully");
    } catch (e) {
      errorMessage.value = 'Failed to create order';
      // SnackbarUtil(errorMessage.value); // Optional: toast/snackbar
    } finally {
      isLoading.value = false;
    }
  }

  /// Optional: Reset order data if needed
  void clearOrder() {
    orderData.value = null;
    errorMessage.value = '';
  }
}
