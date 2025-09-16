import 'package:classic_logistics/constants/api_constants.dart';
import 'package:classic_logistics/models/request/supervisor_requests/update_order_request.dart';
import 'package:classic_logistics/models/response/supervisor_responses/create_order_response.dart';
import 'package:classic_logistics/services/api_service.dart';
import 'package:dio/dio.dart';

class UpdateOrderRepo {
  final Dio _dio = ApiService.dio;

  Future<CreateOrderData> updateOrder(UpdateOrderRequest request) async {
    final response = await _dio.post(
      ApiConstants.updateorderdetailsUrl, 
      data: request.toJson(),
    );

    return CreateOrderData.fromJson(response.data);
  }
}
