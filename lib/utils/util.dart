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
