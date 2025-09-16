import 'package:classic_logistics/constants/api_constants.dart';
import 'package:classic_logistics/models/request/driver_requests/otp_verification_request.dart';
import 'package:classic_logistics/models/response/deriver_responses/otp_verification_response.dart';
import 'package:classic_logistics/services/api_service.dart';
import 'package:dio/dio.dart';

class OtpVerificationRepo {
  final Dio _dio = ApiService.dio;

  Future<OtpVerificationResponse> verifyOtp(OtpVerificationRequest request) async {
    final response = await _dio.post(
      ApiConstants.driververifyotpUrl,
      data: request.toJson(),
    );

    return OtpVerificationResponse.fromJson(response.data);
  }
}
