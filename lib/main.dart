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
      //   ),
      //   textTheme: const TextTheme(
      //     bodyLarge: TextStyle(color: DarkColors.textBlack),
      //     bodyMedium: TextStyle(color: DarkColors.textBlack),
      //   ),
      // ),
      // themeMode: currentTheme,
      initialRoute: AppRoutes.onboarding,
      getPages: AppRoutes.getRoutes(),
    );
  }
}
