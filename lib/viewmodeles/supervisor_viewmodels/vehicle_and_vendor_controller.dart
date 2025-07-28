import 'package:classic_logistics/repository/supervisor%20repo/vehicle_and_vendor_repo.dart';
import 'package:get/get.dart';

class VehicleAndVendorController extends GetxController {
  final VehicleAndVendorRepo _repo = VehicleAndVendorRepo();

  var totalVehicle = 0.obs;
  var totalVendor = 0.obs;
  var isLoading = false.obs;
  var error = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchTotalAndCompletedTrips();
  }

  Future<void> fetchTotalAndCompletedTrips() async {
    isLoading.value = true;
    error.value = '';

    try {
      final response = await _repo.vehicleandvendorfetch();

      if (response.status) {
        totalVehicle.value = response.data.totalVehicle;
        totalVendor.value = response.data.totalVendor;
      } else {
        error.value = response.message.isNotEmpty
            ? response.message
            : 'Something went wrong';
      }
    } catch (e) {
      print("❌ Exception in TotalAndCompletedTripController: $e");
      error.value = "Failed to load trip stats.";
    } finally {
      isLoading.value = false;
    }
  }
}
