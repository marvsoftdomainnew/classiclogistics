// import 'package:classic_logistics/constants/api_constants.dart';
// import 'package:classic_logistics/models/response/seupervisor_profile_response.dart';
// import 'package:classic_logistics/services/api_service.dart';
// import 'package:dio/dio.dart';

// class SupervisorProfileRepo {
//   final Dio _dio = ApiService.dio;
//   Future<GetSupervisorProfileResponse> getSupervisorProfile() async {
//     final response = await _dio.get(ApiConstants.driverprofileUrl);
//     return GetSupervisorProfileResponse.fromJson(response.data);
//   }
// }


import 'package:classic_logistics/constants/api_constants.dart';
import 'package:classic_logistics/models/response/supervisor_responses/seupervisor_profile_response.dart';
import 'package:classic_logistics/services/api_service.dart';
import 'package:dio/dio.dart';

class SupervisorProfileRepo {
  final Dio _dio = ApiService.dio;

  Future<GetSupervisorProfileResponse> getSupervisorProfile() async {
    final response = await _dio.get(ApiConstants.supervisorprofileUrl);
    return GetSupervisorProfileResponse.fromJson(response.data);
  }
}
