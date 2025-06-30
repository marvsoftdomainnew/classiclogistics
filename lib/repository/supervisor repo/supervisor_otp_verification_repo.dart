import 'package:classic_logistics/constants/api_constants.dart';
import 'package:classic_logistics/models/request/supervisor_requests/supervisor_otp_verification_request.dart';
import 'package:classic_logistics/models/response/supervisor_responses/supervisor_otp_verification_response.dart';
import 'package:classic_logistics/services/api_service.dart';
import 'package:dio/dio.dart';

class SupervisorOtpVerificationRepo {
  final Dio _dio = ApiService.dio;

  Future<SupervisorOtpVerificationResponse> verifyOtp(SupervisorOtpVerificationRequest request) async {
    final response = await _dio.post(
      ApiConstants.supervisorverifyotpUrl,
      data: request.toJson(),
    );

    return SupervisorOtpVerificationResponse.fromJson(response.data);
  }
}
// .