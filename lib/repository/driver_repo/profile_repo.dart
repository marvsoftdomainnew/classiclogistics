import 'package:classic_logistics/constants/api_constants.dart';
import 'package:classic_logistics/models/response/deriver_responses/profile_response.dart';
import 'package:classic_logistics/services/api_service.dart';
import 'package:dio/dio.dart';

class ProfileRepo {
  final Dio _dio = ApiService.dio;
  Future<GetProfileResponse> getProfile() async {
    final response = await _dio.get(ApiConstants.driverprofileUrl);
    return GetProfileResponse.fromJson(response.data);
  }
}
