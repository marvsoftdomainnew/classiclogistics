import 'package:classic_logistics/models/response/supervisor_responses/vehicle_list_response.dart';
import 'package:classic_logistics/repository/supervisor%20repo/vehicle_list_repo.dart';
import 'package:get/get.dart';

class VehicleListController extends GetxController {
  final VehicleListRepo _repo = VehicleListRepo();

  var vehicle = <VehicleData>[].obs;
  var isLoading = true.obs;
  var error = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchVehicles(); // ✅ updated method name for clarity
  }

  Future<void> fetchVehicles() async {
    isLoading.value = true;
    error.value = '';
    try {
      final response = await _repo.fetchVehicles();

      print("Status: ${response.status}");
      print("Data Length: ${response.data.length}");

      if (response.status == true) {
        if (response.data.isNotEmpty) {
          vehicle.value = response.data;
        } else {
          error.value = 'No vehicles found.';
        }
      } else {
        error.value = response.message; // use backend message
      }
    } catch (e) {
      print("Exception: $e");
      error.value = "Something went wrong while fetching vehicles.";
    } finally {
      isLoading.value = false;
    }
  }
}
