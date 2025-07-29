import 'package:get/get.dart';
import 'package:classic_logistics/models/response/deriver_responses/trip_response.dart';
import 'package:classic_logistics/repository/driver_repo/trip_repo.dart';

class TripController extends GetxController {
  final TripRepo _repo = TripRepo();

  var trips = <TripData>[].obs;
  var isLoading = false.obs;
  var error = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchTrips();
  }

  Future<void> fetchTrips() async {
    isLoading.value = true;
    error.value = '';
    try {
      final response = await _repo.fetchTrips();

      print("✅ Status: ${response.status}");
      print("📦 Trips Found: ${response.data.length}");
      print("📦 Trips Found: ${response.data.length}");

      if (response.status && response.data.isNotEmpty) {
        trips.value = response.data;
      } else if (response.status && response.data.isEmpty) {
        error.value = 'No trips found.';
        trips.clear();
      } else {
        error.value = response.message.isNotEmpty ? response.message : 'Something went wrong';
      }
    } catch (e) {
      print("❌ Exception in fetchTrips: $e");
      error.value = "Failed to load trips.";
    } finally {
      isLoading.value = false;
    }
  }
}
