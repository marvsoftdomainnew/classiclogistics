import 'package:classic_logistics/constants/api_constants.dart';
import 'package:classic_logistics/models/response/supervisor_responses/order_detail_response.dart';
import 'package:classic_logistics/services/api_service.dart';
import 'package:dio/dio.dart';

class OrderDetailRepo {
  final Dio _dio = ApiService.dio;

  Future<OrderDetailResponse> fetchOrderDetail({required String orderId}) async {
    final response = await _dio.get('${ApiConstants.orderdetailsUrl}/$orderId');
    return OrderDetailResponse.fromJson(response.data);
  }
}
