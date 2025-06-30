import 'dart:convert';

import 'package:classic_logistics/constants/app_keys.dart';
import 'package:classic_logistics/models/request/supervisor_requests/supervisor_otp_verification_request.dart';
import 'package:classic_logistics/repository/supervisor%20repo/supervisor_otp_verification_repo.dart';
import 'package:classic_logistics/roots/app_routes.dart';
import 'package:classic_logistics/utils/util.dart';
import 'package:dio/dio.dart';
import 'package:get/get.dart';
import '../../services/sharedpreferences_service.dart';

class SupervisorOtpVerificationController extends GetxController {
  final SupervisorOtpVerificationRepo _repository =
      SupervisorOtpVerificationRepo();
  var isLoading = false.obs;
  var errorMessage = ''.obs;
  Future<void> verifyOtp({required int mobile, required int otp}) async {
    isLoading.value = true;
    errorMessage.value = '';

    try {
      final request =
          SupervisorOtpVerificationRequest(mobile: mobile, otp: otp);
      final response = await _repository.verifyOtp(request);

      if (response.status == true && response.data != null) {
        final token = response.data?.token ?? '';
        final user = response.data?.user;

        final prefs = await SharedPreferencesService.getInstance();

        await prefs.setBool(AppKeys.isLoggedIn, true);
        await prefs.setString(AppKeys.token, token);

        if (user != null) {
          final userJson = jsonEncode(user);
          await prefs.setString(AppKeys.userData, userJson);
        }

        SnackbarUtil.showSuccess("Success", response.message);
        Get.offAllNamed(AppRoutes.supervisorDashboard);
      } else {
        // Backend responded with status: false, but no HTTP error
        SnackbarUtil.showError("Wrong", response.message);
      }
    } on DioError catch (dioError) {
      String message = "Something went wrong";

      if (dioError.response != null &&
          dioError.response?.data != null &&
          dioError.response?.data is Map<String, dynamic>) {
        final data = dioError.response!.data as Map<String, dynamic>;
        message = data['message'] ?? message;
      }

      errorMessage.value = message;
      SnackbarUtil.showError("Error", message);
    } catch (e) {
      // Fallback for unexpected errors
      errorMessage.value = "Unexpected error occurred";
      SnackbarUtil.showError("Error", errorMessage.value);
    } finally {
      isLoading.value = false;
    }
  }
}
