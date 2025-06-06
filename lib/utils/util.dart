// import 'package:classic_logistics/constants/app_colors.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:get/get_core/src/get_main.dart';

// class SnackbarUtil {
//   static void showSuccess(String title, String message) {
//     Get.snackbar(
//       title,
//       message,
//       backgroundColor: AppColors.successGreen,
//       colorText: AppColors.white,
//       snackPosition: SnackPosition.BOTTOM,
//       margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
//       borderRadius: 12,
//       duration: const Duration(seconds: 2),
//       snackStyle: SnackStyle.FLOATING,
//       isDismissible: true,
//       forwardAnimationCurve: Curves.easeOut,
//       reverseAnimationCurve: Curves.easeIn,
//     );
//   }

//   static void showError(String title, String message) {
//     Get.snackbar(
//       title,
//       message,
//       backgroundColor: AppColors.errorRed,
//       colorText: AppColors.white,
//       snackPosition: SnackPosition.BOTTOM,
//       margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
//       borderRadius: 12,
//       duration: const Duration(seconds: 2),
//       snackStyle: SnackStyle.FLOATING,
//       isDismissible: true,
//       forwardAnimationCurve: Curves.easeOut,
//       reverseAnimationCurve: Curves.easeIn,
//     );
//   }
// }


import 'package:classic_logistics/constants/app_colors.dart';
import 'package:fluttertoast/fluttertoast.dart';

class SnackbarUtil {
  static void showSuccess(String title, String message) {
    Fluttertoast.showToast(
      msg: "$title $message",
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      backgroundColor: AppColors.successGreen,
      textColor: AppColors.white,
      fontSize: 16.0,
    );
  }

  static void showError(String title, String message) {
    Fluttertoast.showToast(
      msg: "$title $message",
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      backgroundColor: AppColors.errorRed,
      textColor: AppColors.white,
      fontSize: 16.0,
    );
  }
}
