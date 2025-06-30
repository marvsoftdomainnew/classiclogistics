import 'package:classic_logistics/driver_view/driver_trips/driver_trip_list.dart';
import 'package:classic_logistics/profileuser/accountpage.dart';
import 'package:classic_logistics/profileuser/editprofilepage.dart';
import 'package:classic_logistics/profileuser/privacypolicypage.dart';
import 'package:classic_logistics/driver_view/driver_trips/trip_details_page.dart';
import 'package:classic_logistics/supervisor/supervisor_auth/Supervisor_otp_verification.dart';
import 'package:classic_logistics/supervisor/supervisor_auth/supervisor_login_screen.dart';
import 'package:classic_logistics/supervisor/supervisor_views/super_visor_orderdetails_screen.dart';
import 'package:classic_logistics/supervisor/supervisor_views/supervisor_create_order.dart';
import 'package:classic_logistics/supervisor/supervisor_views/supervisor_dashboard.dart';
import 'package:classic_logistics/supervisor/supervisor_views/supervisor_order_list.dart';
import 'package:classic_logistics/supervisor/supervisor_views/update_order_screen.dart';
import 'package:get/get_navigation/src/routes/get_route.dart';
import 'package:get/get_navigation/src/routes/transitions_type.dart';
import 'package:classic_logistics/driver_view/driver_auth/driver_login_screen.dart';
import 'package:classic_logistics/driver_view/driver_dashboard/driver_home_screen.dart';
import 'package:classic_logistics/driver_view/driver_dashboard/driver_dashboard_screen.dart';
import 'package:classic_logistics/driver_view/onboarding/onboarding_screen.dart';
import 'package:classic_logistics/driver_view/splashscreen.dart';

class AppRoutes {
  static const driverLogin = '/driverLogin';
  static const otpVerification = '/otpVerification';
  static const supervisorOtpVerification = '/supervisorotpverification';
  static const splash = '/splash';
  static const driverDashboard = '/driverDashboard';
  static const driverHome = '/driverHome';
  static const onboarding = '/onboarding';
  static const tripdetails = '/tripdetails';
  static const drivereditprofile = '/driverssseditprofile';
  static const trips = '/trips';
  static const driverfeedback = '/feedback';
  static const driveraccount = '/accountpage';
  static const privacypolicy = '/privecypolicy';
  static const appversion = '/appversion';
  static const helpandsupport = '/helpandsupport';
  static const supervisorDashboard = '/supervisordashboard';
  static const supervisorlogin = '/supervisorloginscreen';
  static const supervisorOrderlist = '/supervisororderlist';
  static const supervisorOrderdetails = '/supervisororderdetails';
  static const supervisorCreateOrders = '/supervisorCreateOrders';
  static const supervisorUpdateOrders = '/updateorders';

  static const _defaultTransition = Transition.cupertino;
  static const _transitionDuration = Duration(milliseconds: 500);

  static GetPage _buildPage({
    required String name,
    required GetPageBuilder page,
  }) {
    return GetPage(
      name: name,
      page: page,
      transition: _defaultTransition,
      transitionDuration: _transitionDuration,
    );
  }

  static List<GetPage> getRoutes() {
    return [
      _buildPage(name: driverLogin, page: () => DriverLoginScreen()),
      _buildPage(name: splash, page: () => SplashScreen()),
      _buildPage(name: driverHome, page: () => DriverHomeScreen()),
      _buildPage(name: driverDashboard, page: () => DriverDashboardScreen()),
      _buildPage(name: onboarding, page: () => OnboardingScreen()),
      _buildPage(name: tripdetails, page: () => TripDetailsScreen()),
      _buildPage(name: drivereditprofile, page: () => EditProfilePage()),
      // _buildPage(name: driverfeedback, page: () => FeedbackPage()),
      _buildPage(name: driveraccount, page: () => BankAccountPage()),
      _buildPage(name: privacypolicy, page: () => PrivacyPolicyPage()),
            // _buildPage(name: supervisorDashboard, page: () => SupervisorDashboardRedesigned()),

      _buildPage(name: supervisorDashboard, page: () => SupervisorDashboard()),
      _buildPage(name: supervisorlogin, page: () => SupervisorLoginScreen()),
      _buildPage(name: supervisorCreateOrders, page: () => SupervisorCreateOrder()),
      _buildPage(
          name: supervisorOrderlist, page: () => SupervisorOrderListScreen()),
      _buildPage(
          name: supervisorOrderdetails,
          page: () => SuperVisorOrderDetailsScreen()),
          _buildPage(name: supervisorUpdateOrders, page: () => UpdateOrderScreen()),

      _buildPage(name: trips, page: () => TripListScreen()),
      // _buildPage(name: helpandsupport, page: () => HelpAndSupportPage()),
    ];
  }
}
