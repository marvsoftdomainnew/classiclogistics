import 'package:classic_logistics/constants/api_constants.dart';
import 'package:classic_logistics/models/request/supervisor_requests/supervisor_create_order_request.dart';
import 'package:classic_logistics/models/response/supervisor_responses/create_order_response.dart';
import 'package:classic_logistics/services/api_service.dart';
import 'package:dio/dio.dart';

class CreateOrderRepo {
  final Dio _dio = ApiService.dio;

  Future<CreateOrderData> createOrder(CreateOrderRequest request) async {
    final response = await _dio.post(
      ApiConstants.createorderUrl, 
      data: request.toJson(),
    );

    return CreateOrderData.fromJson(response.data);
  }
}
