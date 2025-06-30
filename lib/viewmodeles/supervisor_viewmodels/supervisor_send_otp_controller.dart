import 'package:classic_logistics/models/request/supervisor_requests/supervisor_send_otp_request.dart';
import 'package:classic_logistics/models/response/supervisor_responses/supervisor_send_otp_response.dart';
import 'package:classic_logistics/repository/supervisor%20repo/supervisor_send_otp_repo.dart';
import 'package:classic_logistics/utils/util.dart';
import 'package:dio/dio.dart';
import 'package:get/get.dart';

class SupervisorSendOtpController extends GetxController {
  final SupervisorSendOtpRepo _repository = SupervisorSendOtpRepo();
  var isLoading = false.obs;
  var errorMessage = ''.obs;

  Future<void> sendOtp({required int mobile}) async {
    isLoading.value = true;
    errorMessage.value = '';

    try {
      final request = SupervisorSendOtpRequest(mobile: mobile);
      final SupervisorSendOtpResponse response = await _repository.sendOtp(request);

      if (response.status == true) {
        SnackbarUtil.showSuccess("OTP Sent", response.message);
        // Optionally navigate to OTP screen:
        // Get.toNamed(AppRoutes.otpScreen, arguments: mobile);
      } else {
        SnackbarUtil.showError("Failed", response.message);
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
      errorMessage.value = "Unexpected error occurred";
      SnackbarUtil.showError("Error", errorMessage.value);
    } finally {
      isLoading.value = false;
    }
  }
}

