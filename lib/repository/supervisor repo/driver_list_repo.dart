import 'package:classic_logistics/constants/api_constants.dart';
import 'package:classic_logistics/models/response/supervisor_responses/driver_list_response.dart';
import 'package:classic_logistics/services/api_service.dart';
import 'package:dio/dio.dart';

class DriverListRepo {
  final Dio _dio = ApiService.dio;

  Future<DriverListResponse> fetchDriver() async {
    final response = await _dio.get(ApiConstants.driverlist);
    return DriverListResponse.fromJson(response.data);
  }
}
