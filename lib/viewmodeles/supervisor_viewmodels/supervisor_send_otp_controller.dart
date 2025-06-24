import 'package:classic_logistics/models/request/driver_requests/send_otp_rquest.dart';
import 'package:classic_logistics/models/response/deriver_responses/send_otp_response.dart';
import 'package:classic_logistics/repository/driver_repo/send_otp_repo.dart';
import 'package:classic_logistics/utils/util.dart';
import 'package:dio/dio.dart';
import 'package:get/get.dart';

class SupervisorSendOtpController extends GetxController {
  final SendOtpRepo _repository = SendOtpRepo();
  var isLoading = false.obs;
  var errorMessage = ''.obs;

  Future<void> sendOtp({required int mobile}) async {
    isLoading.value = true;
    errorMessage.value = '';

    try {
      final request = SendOtpRequest(mobile: mobile);
      final SendOtpResponse response = await _repository.sendOtp(request);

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

