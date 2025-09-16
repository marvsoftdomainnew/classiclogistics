import 'package:classic_logistics/constants/api_constants.dart';
import 'package:classic_logistics/models/request/driver_requests/send_otp_rquest.dart';
import 'package:classic_logistics/models/response/deriver_responses/send_otp_response.dart';
import 'package:classic_logistics/services/api_service.dart';
import 'package:dio/dio.dart';

class SendOtpRepo {
  final Dio _dio = ApiService.dio;

  Future<SendOtpResponse > sendOtp(SendOtpRequest request) async {
    final response = await _dio.post(
      ApiConstants.driversendotpUrl,
      data: request.toJson(),
    );
    return SendOtpResponse.fromJson(response.data);
  }
}
