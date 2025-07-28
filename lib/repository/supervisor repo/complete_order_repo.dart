import 'package:classic_logistics/constants/api_constants.dart';
import 'package:classic_logistics/models/response/supervisor_responses/complete_order_response.dart';
import 'package:classic_logistics/services/api_service.dart';
import 'package:dio/dio.dart';

class UpdateOrderStatusRepo {
  final Dio _dio = ApiService.dio;

  Future<OrderStatusResponse> updateOrderStatus(String orderId) async {
    final response = await _dio.post(
      "${ApiConstants.completeorderurl}/$orderId", // assuming POST method
    );

    return OrderStatusResponse.fromJson(response.data);
  }
}
