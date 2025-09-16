import 'package:classic_logistics/constants/api_constants.dart';
import 'package:classic_logistics/models/request/supervisor_requests/supervisor_send_otp_request.dart';
import 'package:classic_logistics/models/response/supervisor_responses/supervisor_send_otp_response.dart';
import 'package:classic_logistics/services/api_service.dart';
import 'package:dio/dio.dart';

class SupervisorSendOtpRepo {
  final Dio _dio = ApiService.dio;

  Future<SupervisorSendOtpResponse > sendOtp(SupervisorSendOtpRequest request) async {
    final response = await _dio.post(
      ApiConstants.supervisorsendotpUrl,
      data: request.toJson(),
    );
    return SupervisorSendOtpResponse.fromJson(response.data);
  }
}
