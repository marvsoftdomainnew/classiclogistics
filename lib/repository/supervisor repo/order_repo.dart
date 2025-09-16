import 'package:classic_logistics/constants/api_constants.dart';
import 'package:classic_logistics/models/response/supervisor_responses/order_response.dart';
import 'package:classic_logistics/services/api_service.dart';
import 'package:dio/dio.dart';

class OrderRepo {
  final Dio _dio = ApiService.dio;

  Future<OrdersResponse> fetchOrders() async {
    final response = await _dio.get(ApiConstants.supervisororderUrl);
    return OrdersResponse.fromJson(response.data);
  }
}
