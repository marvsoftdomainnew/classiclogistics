import 'package:classic_logistics/repository/supervisor%20repo/order_detail_repo.dart';
import 'package:get/get.dart';
import 'package:classic_logistics/models/response/supervisor_responses/order_detail_response.dart';
import 'package:dio/dio.dart';

class OrderDetailController extends GetxController {
  final OrderDetailRepo _repo = OrderDetailRepo();

  var isLoading = false.obs;
  var orderDetail = Rxn<OrderDetailResponse>();
  var errorMessage = ''.obs;

  Future<void> fetchOrderDetail(String orderId) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';
      final result = await _repo.fetchOrderDetail(orderId: orderId);
      orderDetail.value = result;
    } on DioError catch (e) {
      if (e.response != null && e.response?.data != null) {
        errorMessage.value = e.response?.data['message'] ?? 'Something went wrong';
      } else {
        errorMessage.value = e.message ?? 'Unknown error';
      }
    } catch (e) {
      errorMessage.value = e.toString();
    } finally {
      isLoading.value = false;
    }
  }
}
