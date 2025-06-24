import 'package:classic_logistics/models/response/supervisor_responses/order_response.dart';
import 'package:get/get.dart';
import '../../repository/supervisor repo/order_repo.dart';

class OrderController extends GetxController {
  final OrderRepo _repo = OrderRepo();

  var orders = <OrderData>[].obs;
  var isLoading = true.obs;
  var error = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchOrders();
  }

  Future<void> fetchOrders() async {
    isLoading.value = true;
    error.value = '';
    try {
      final response = await _repo.fetchOrders();
      print("Status: ${response.status}");
      print("Data Length: ${response.data.length}");

      if (response.status) {
        // ✅ FIXED HERE
        if (response.data.isNotEmpty) {
          orders.value = response.data;
        } else {
          error.value = 'No trips found.';
        }
      } else {
        error.value = response.message ?? 'Failed to load trips.';
      }
    } catch (e) {
      print("Exception: $e");
      error.value = 'Orders Not Found.';
    } finally {
      isLoading.value = false;
    }
  }
}
  // Future<void> fetchTrips() async {
  //   isLoading.value = true;
  //   error.value = '';
  //   try {
  //     final response = await _repo.fetchTrips();
  //     print("Status: ${response.status}");
  //     print("Data Length: ${response.data.length}");
      
  //     if (response.status == 200) {
  //       if (response.data.isNotEmpty) {
  //         trips.value = response.data;
  //       } else {
  //         error.value = 'No trips found.';
  //       }
  //     } else {
  //       error.value = response.message ?? 'Failed to load trips.';
  //     }
  //   } catch (e) {
  //     print("Exception: $e");
  //     error.value = 'Unexpected error occurred.';
  //   } finally {
  //     isLoading.value = false;
  //   }

// }
