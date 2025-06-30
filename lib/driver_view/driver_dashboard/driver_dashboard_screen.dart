import 'package:classic_logistics/driver_view/driver_dashboard/driver_profilepage.dart';
import 'package:classic_logistics/driver_view/driver_trips/driver_trip_list.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
import 'package:classic_logistics/constants/app_colors.dart';
import 'driver_home_screen.dart';

class DriverDashboardScreen extends StatefulWidget {
  @override
  State<DriverDashboardScreen> createState() => _DriverDashboardScreenState();
}

class _DriverDashboardScreenState extends State<DriverDashboardScreen> {
  int _selectedIndex = 0;
  DateTime? _lastBackPressed;

  final List<Widget> _widgetOptions = <Widget>[
    DriverHomeScreen(),
    TripListScreen(),
    ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        if (_selectedIndex != 0) {
          setState(() {
            _selectedIndex = 0;
          });
          return false;
        }

        DateTime now = DateTime.now();
        if (_lastBackPressed == null ||
            now.difference(_lastBackPressed!) > Duration(seconds: 3)) {
          _lastBackPressed = now;
          Fluttertoast.showToast(
            msg: "Press back again to exit",
            toastLength: Toast.LENGTH_SHORT,
            gravity: ToastGravity.BOTTOM,
            backgroundColor: Colors.black87,
            textColor: Colors.white,
            fontSize: 14.0,
          );
          return false;
        }

        return true; // Exit the app
      },
      child: Scaffold(
        body: _widgetOptions[_selectedIndex],
        bottomNavigationBar: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0),
          child: SafeArea(
            top: false,
            child: Container(
              decoration: BoxDecoration(
                color: AppColors.appbarcolor,
                borderRadius: BorderRadius.circular(80),
                boxShadow: [
                  BoxShadow(
                    blurRadius: 20,
                    color: Colors.black.withOpacity(.1),
                  ),
                ],
              ),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: GNav(
                gap: 8,
                iconSize: 24,
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                duration: const Duration(milliseconds: 800),
                tabBackgroundColor: Colors.white,
                activeColor: AppColors.appbarcolor,
                color: Colors.white,
                tabs: [
                  GButton(
                    icon: Icons.dashboard,
                    text: 'Dashboard',
                  ),
                  GButton(
                    icon: Icons.mode_of_travel_outlined,
                    text: 'Trips',
                  ),
                  GButton(
                    icon: Icons.person,
                    text: 'Profile',
                  ),
                ],
                selectedIndex: _selectedIndex,
                onTabChange: (index) {
                  setState(() {
                    _selectedIndex = index;
                  });
                },
              ),
            ),
          ),
        ),

        // bottomNavigationBar: Padding(
        //   padding: const EdgeInsets.only(bottom: 5.0, left: 4, right: 4),
        //   child: Container(
        //     height: 70,
        //     decoration: BoxDecoration(
        //       color: AppColors.appbarcolor,
        //       borderRadius: BorderRadius.circular(80),
        //       boxShadow: [
        //         BoxShadow(
        //           blurRadius: 20,
        //           color: Colors.black.withOpacity(.1),
        //         ),
        //       ],
        //     ),
        //     child: SafeArea(
        //       top: false, // Only apply SafeArea padding to bottom
        //       child: Padding(
        //         padding:
        //         const EdgeInsets.symmetric(vertical: 0, horizontal: 20),
        //         child: GNav(
        //           gap: 8,
        //           iconSize: 24,
        //           padding:
        //           const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        //           duration: const Duration(milliseconds: 800),
        //           tabBackgroundColor: Colors.white,
        //           activeColor: AppColors.appbarcolor,
        //           color: Colors.white,
        //           tabs: [
        //             GButton(
        //               icon: Icons.dashboard,
        //               text: 'Dashboard',
        //             ),
        //             GButton(
        //               icon: Icons.mode_of_travel_outlined,
        //               text: 'Trips',
        //             ),
        //             GButton(
        //               icon: Icons.person,
        //               text: 'Profile',
        //             ),
        //           ],
        //           selectedIndex: _selectedIndex,
        //           onTabChange: (index) {
        //             setState(() {
        //               _selectedIndex = index;
        //             });
        //           },
        //         ),
        //       ),
        //     ),
        //   ),
        // ),
      ),
    );
  }
}
