import 'package:classic_logistics/repository/trip_repo.dart';
import 'package:classic_logistics/roots/app_routes.dart';
import 'package:classic_logistics/utils/util.dart';
import 'package:get/get.dart';

class TripListController extends GetxController {
  final TripRepo _repository = TripRepo();
  var isLoading = false.obs;
  var errorMessage = ''.obs;
  Future<void> veriftripyOtp({required int mobile, required int otp}) async {
    isLoading.value = true;
    errorMessage.value = '';

    try {
      final response = await _repository.fetchTrips();

      if (response.status == true && response.data != null) {

        SnackbarUtil.showSuccess(
            "Success", 
            response.message);
        Get.offAllNamed(AppRoutes.driverDashboard);
      } else {
        // Backend responded with status: false, but no HTTP error
        SnackbarUtil.showError("Wrong", response.message );
      }
    } catch (e) {
      // Fallback for unexpected errors
      errorMessage.value = "Unexpected error occurred";
      SnackbarUtil.showError("Error", errorMessage.value);
    } finally {
      isLoading.value = false;
    }
  }
}
