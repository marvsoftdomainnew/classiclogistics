import 'package:classic_logistics/constants/api_constants.dart';
import 'package:classic_logistics/models/response/supervisor_responses/vehicle_list_response.dart';
import 'package:classic_logistics/services/api_service.dart';
import 'package:dio/dio.dart';

class VehicleListRepo {
  final Dio _dio = ApiService.dio;

  Future<VehicleResponse> fetchVehicles() async {
    final response = await _dio.get(ApiConstants.vehiclelsit);
    return VehicleResponse.fromJson(response.data);
  }
}
