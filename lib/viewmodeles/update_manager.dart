import 'package:flutter/material.dart';
import 'package:in_app_update/in_app_update.dart';

class UpdateManager {
  static Future<void> checkForUpdate(BuildContext context) async {
    try {
      AppUpdateInfo updateInfo = await InAppUpdate.checkForUpdate();

      if (updateInfo.updateAvailability == UpdateAvailability.updateAvailable) {
        if (updateInfo.immediateUpdateAllowed) {
          // Force update
          InAppUpdate.performImmediateUpdate().catchError((e) {
            debugPrint("Immediate update failed: $e");
          });
        } else if (updateInfo.flexibleUpdateAllowed) {
          // Flexible update
          InAppUpdate.startFlexibleUpdate().then((_) {
            InAppUpdate.completeFlexibleUpdate().catchError((e) {
              debugPrint("Complete update failed: $e");
            });
          }).catchError((e) {
            debugPrint("Flexible update failed: $e");
          });
        }
      }
    } catch (e) {
      debugPrint("Error checking for updates: $e");
    }
  }
}
