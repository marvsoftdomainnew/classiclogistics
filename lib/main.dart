import 'package:classic_logistics/roots/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
// import 'package:get_storage/get_storage.dart';
import 'constants/app_colors.dart';
import 'constants/app_strings.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(MyApp());
}

// void main() async {
//   WidgetsFlutterBinding.ensureInitialized();
//   final prefs = await SharedPreferences.getInstance();
//   final token = prefs.getString('auth_token');
//   final seen = prefs.getBool('onboarding_seen') ?? false;

//   String initialRoute;
//   if (token != null && token.isNotEmpty) {
//     initialRoute = AppRoutes.driverDashboard;
//   } else if (seen) {
//     initialRoute = AppRoutes.driverLogin;
//   } else {
//     initialRoute = AppRoutes.onboarding;
//   }

//   runApp(MyApp(initialRoute));
// }
class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: AppStrings.appName,
      theme: ThemeData.light().copyWith(
        primaryColor: AppColors.primary,
        scaffoldBackgroundColor: AppColors.white,
        colorScheme: const ColorScheme.light(
          primary: AppColors.primary,
          secondary: AppColors.secondary,
        ),
        textTheme: ThemeData.light().textTheme.apply(
              fontFamily: 'Poppins',
            ),
      ),
      // darkTheme: ThemeData.dark().copyWith(
      //   primaryColor: DarkColors.primaryColor,
      //   scaffoldBackgroundColor: DarkColors.black,
      //   colorScheme: const ColorScheme.dark(
      //     primary: DarkColors.primaryColor,
      //     secondary: DarkColors.secondaryColor,
      //   ),a
      //   textTheme: const TextTheme(
      //     bodyLarge: TextStyle(color: DarkColors.textBlack),
      //     bodyMedium: TextStyle(color: DarkColors.textBlack),
      //   ),
      // ),
      // themeMode: currentTheme,
      initialRoute: AppRoutes.splash,
      getPages: AppRoutes.getRoutes(),
    );
  }
}
