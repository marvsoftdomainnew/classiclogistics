import 'package:classic_logistics/constants/api_constants.dart';
import 'package:classic_logistics/models/response/supervisor_responses/vendor_list_response.dart';
import 'package:classic_logistics/services/api_service.dart';
import 'package:dio/dio.dart';

class VendorListRepo {
  final Dio _dio = ApiService.dio;

  Future<VendorListResponse> fetchVendors() async {
    final response = await _dio.get(ApiConstants.vendorlist);
    return VendorListResponse.fromJson(response.data);
  }
}
