import 'package:get/get.dart';
import 'package:classic_logistics/repository/driver_repo/total_and_completed_trip_repo.dart';

class TotalAndCompletedTripController extends GetxController {
  final TotalAndCompletedTripRepo _repo = TotalAndCompletedTripRepo();

  var totalTrips = 0.obs;
  var completedTrips = 0.obs;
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
      final response = await _repo.fetchcompleteandtotalTrips();

      if (response.status) {
        totalTrips.value = response.data.totalTrip;
        completedTrips.value = response.data.completedTrip;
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
