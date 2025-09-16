import 'package:classic_logistics/constants/app_keys.dart';
import 'package:classic_logistics/models/request/driver_requests/otp_verification_request.dart';
import 'package:classic_logistics/repository/driver_repo/otp_verification_repo.dart';
import 'package:classic_logistics/roots/app_routes.dart';
import 'package:classic_logistics/utils/util.dart';
import 'package:dio/dio.dart';
import 'package:get/get.dart';
import '../../services/sharedpreferences_service.dart';

class OtpVerificationController extends GetxController {
  final OtpVerificationRepo _repository = OtpVerificationRepo();
  var isLoading = false.obs;
  var errorMessage = ''.obs;
  Future<void> verifyOtp({required int mobile, required int otp}) async {
    isLoading.value = true;
    errorMessage.value = '';

    try {
      final request = OtpVerificationRequest(mobile: mobile, otp: otp);
      final response = await _repository.verifyOtp(request);

      if (response.status == true && response.data != null) {
        final token = response.data?.token ?? '';

        final prefs = await SharedPreferencesService.getInstance();
        await prefs.setBool(AppKeys.isLoggedIn, true);
        await prefs.setString(AppKeys.token, token);
  //        await prefs.setString('auth_token', token); // For splash screen check
  // await prefs.setString('user_role', 'driver');

        SnackbarUtil.showSuccess(
            "Success", 
            response.message);
        Get.offAllNamed(AppRoutes.driverDashboard);
      } else {
        // Backend responded with status: false, but no HTTP error
        SnackbarUtil.showError("Wrong", response.message );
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
