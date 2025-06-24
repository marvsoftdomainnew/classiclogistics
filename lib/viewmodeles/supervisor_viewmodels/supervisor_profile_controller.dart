import 'package:classic_logistics/constants/app_keys.dart';
import 'package:classic_logistics/models/response/supervisor_responses/seupervisor_profile_response.dart';
import 'package:classic_logistics/repository/supervisor%20repo/supervisor_profile_repo.dart';
import 'package:classic_logistics/roots/app_routes.dart';
import 'package:classic_logistics/utils/util.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SupervisorProfileController extends GetxController {
  final SupervisorProfileRepo _repository = SupervisorProfileRepo();

  var isLoading = false.obs;
  var errorMessage = ''.obs;
  var supervisorProfileData = Rxn<SupervisorProfileData>();

  @override
  void onInit() {
    super.onInit();
    fetchProfile(); 
  }

  Future<void> fetchProfile() async {
    isLoading.value = true;
    errorMessage.value = '';
    try {
      final response = await _repository.getSupervisorProfile();

      if (response.status == true && response.data != null) {
        supervisorProfileData.value = response.data;
      } else {
        errorMessage.value = response.message;
        SnackbarUtil.showError("Error", errorMessage.value);
      }
    } catch (e) {
      errorMessage.value = "Something went wrong: $e";
      SnackbarUtil.showError("Error", errorMessage.value);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> supervisorlogout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(AppKeys.token);
    await prefs.remove('onboarding_seen');
    Get.offAllNamed(AppRoutes.supervisorlogin);
  }
}
