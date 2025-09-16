import 'package:classic_logistics/models/response/deriver_responses/profile_response.dart';
import 'package:classic_logistics/repository/driver_repo/profile_repo.dart';
import 'package:classic_logistics/roots/app_routes.dart';
import 'package:classic_logistics/utils/util.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProfileController extends GetxController {
  final ProfileRepo _repository = ProfileRepo();

  var isLoading = false.obs;
  var errorMessage = ''.obs;
  var profileData = Rxn<ProfileData>();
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
    Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('auth_token');
    await prefs.remove('onboarding_seen');
    Get.offAllNamed(AppRoutes.driverLogin);
  }
}
