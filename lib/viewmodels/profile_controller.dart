import 'package:classic_logistics/models/response/profile_response.dart';
import 'package:classic_logistics/repository/profile_repo.dart';
import 'package:classic_logistics/utils/util.dart';
import 'package:get/get.dart';

class ProfileController extends GetxController {
  final ProfileRepo _repository = ProfileRepo();

  var isLoading = false.obs;
  var errorMessage = ''.obs;
  var profileData = Rxn<ProfileData>(); // Fixed type to match model
  @override
  void onInit() {
    super.onInit();
    fetchProfile(); 
  }

  Future<void> fetchProfile() async {
    isLoading.value = true;
    errorMessage.value = '';
    try {
      final response = await _repository.getProfile();

      if (response.status == true && response.data != null) {
        profileData.value = response.data;
        // SnackbarUtil.showSuccess("Success", response.message ?? "Profile loaded");
      } else {
        errorMessage.value = response.message ?? "Failed to load profile";
        SnackbarUtil.showError("Error", errorMessage.value);
      }
    } catch (e) {
      errorMessage.value = "Something went wrong: $e";
      SnackbarUtil.showError("Error", errorMessage.value);
    } finally {
      isLoading.value = false;
    }
  }
}
