import 'package:classic_logistics/models/response/supervisor_responses/driver_list_response.dart';
import 'package:classic_logistics/repository/supervisor%20repo/driver_list_repo.dart';
import 'package:get/get.dart';

class DriverListController extends GetxController {
  final DriverListRepo _repo = DriverListRepo();

  var Driver = <DriverData>[].obs;
  var isLoading = true.obs;
  var error = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchDriver();
  }

  Future<void> fetchDriver() async {
    isLoading.value = true;
    error.value = '';
    try {
      final response = await _repo.fetchDriver();

      print("Status: ${response.status}");
      print("Data Length: ${response.data?.length ?? 0}");

      if (response.status?.toLowerCase() == "success") {
        if (response.data != null && response.data!.isNotEmpty) {
          Driver.value = response.data!;
        } else {
          error.value = 'No vendors found.';
        }
      } else {
        error.value = 'Failed to fetch vendors.';
      }
    } catch (e) {
      print("Exception: $e");
      error.value = "Something went wrong while fetching vendors.";
    } finally {
      isLoading.value = false;
    }
  }
}