import 'package:classic_logistics/constants/api_constants.dart';
import 'package:classic_logistics/models/response/order_response.dart';
import 'package:classic_logistics/services/api_service.dart';
import 'package:dio/dio.dart';

class SupervisorOrderListRepo {
  final Dio _dio = ApiService.dio;

  Future<OrdersResponse> fetchorders() async {
    final response = await _dio.get(ApiConstants.supervisororderUrl);
    return OrdersResponse.fromJson(response.data);
  }

  Future<OrderData> fetchTripDetails(int id) async {
    final response = await _dio.get(ApiConstants.findorderdetailsUrl);

    return OrderData.fromJson(response.data['data']);
  }
}
