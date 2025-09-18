import 'package:classic_logistics/models/response/supervisor_responses/vendor_list_response.dart';
import 'package:classic_logistics/repository/supervisor%20repo/vendor_list_repo.dart';
import 'package:get/get.dart';

class VendorListController extends GetxController {
  final VendorListRepo _repo = VendorListRepo();

  var vendors = <VendorData>[].obs;
  var isLoading = true.obs;
  var error = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchVendors();
  }

  Future<void> fetchVendors() async {
    isLoading.value = true;
    error.value = '';
    try {
      final response = await _repo.fetchVendors();

      print("Status: ${response.status}");
      print("Data Length: ${response.data?.length ?? 0}");

      if (response.status?.toLowerCase() == "success") {
        if (response.data != null && response.data!.isNotEmpty) {
          vendors.value = response.data!;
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
