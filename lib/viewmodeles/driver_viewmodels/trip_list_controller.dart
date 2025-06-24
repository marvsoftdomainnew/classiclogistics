import 'package:get/get.dart';
import 'package:classic_logistics/models/response/deriver_responses/trip_response.dart';
import 'package:classic_logistics/repository/driver_repo/trip_repo.dart';

class TripController extends GetxController {
  final TripRepo _repo = TripRepo();

  var trips = <TripData>[].obs;
  var isLoading = true.obs;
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
      print("Status: ${response.status}");
      print("Data Length: ${response.data.length}");

      if (response.status) {
        // ✅ FIXED HERE
        if (response.data.isNotEmpty) {
          trips.value = response.data;
        } else {
          error.value = 'No trips found.';
        }
      } else {
        error.value = response.message;
      }
    } catch (e) {
      print("Exception: $e");
      error.value = "Trips Not Found";
    } finally {
      isLoading.value = false;
    }
  }
}
  // Future<void> fetchTrips() async {
  //   isLoading.value = true;
  //   error.value = '';
  //   try {
  //     final response = await _repo.fetchTrips();
  //     print("Status: ${response.status}");
  //     print("Data Length: ${response.data.length}");
      
  //     if (response.status == 200) {
  //       if (response.data.isNotEmpty) {
  //         trips.value = response.data;
  //       } else {
  //         error.value = 'No trips found.';
  //       }
  //     } else {
  //       error.value = response.message ?? 'Failed to load trips.';
  //     }
  //   } catch (e) {
  //     print("Exception: $e");
  //     error.value = 'Unexpected error occurred.';
  //   } finally {
  //     isLoading.value = false;
  //   }

// }
