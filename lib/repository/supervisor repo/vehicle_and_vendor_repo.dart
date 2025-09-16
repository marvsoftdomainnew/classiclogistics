import 'package:classic_logistics/constants/api_constants.dart';
import 'package:classic_logistics/models/response/supervisor_responses/vendor_and_vehicle_response.dart';
import 'package:classic_logistics/services/api_service.dart';
import 'package:dio/dio.dart';

class VehicleAndVendorRepo {
  final Dio _dio = ApiService.dio;

  Future<VendorDashboardResponse> vehicleandvendorfetch() async {
    final response = await _dio.get(ApiConstants.vehicalandvendorurl);
    return VendorDashboardResponse.fromJson(response.data);
  }
}
