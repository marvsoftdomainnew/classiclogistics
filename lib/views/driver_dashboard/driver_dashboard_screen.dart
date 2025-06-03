// import 'package:flutter/material.dart';
// import 'package:google_nav_bar/google_nav_bar.dart';
// import 'package:classic_logistics/constants/app_colors.dart';
// import 'package:classic_logistics/profileuser/profilepage.dart';
// import 'driver_home_screen.dart';
// import '../DriverRegistration.dart';
// import '../driverbonouspage.dart';
//
// class DriverDashboardScreen extends StatefulWidget {
//   @override
//   State<DriverDashboardScreen> createState() => _DriverDashboardScreenState();
// }
//
// class _DriverDashboardScreenState extends State<DriverDashboardScreen> {
//   int _selectedIndex = 0;
//   List<Widget> _widgetOptions = <Widget>[
//     DriverHomeScreen(),
//     DriverRegistrationPage(),
//     DriverBonusPage(),
//     ProfilePage(),
//   ];
//
//   @override
//   Widget build(BuildContext context) {
//     return WillPopScope(
//       onWillPop: () async {
//         if (_selectedIndex != 0) {
//           setState(() {
//             _selectedIndex = 0;
//           });
//           return false; // Do not exit the app
//         }
//         return true; // Exit the app
//       },
//       child: Scaffold(
//         body: Center(
//           child: _widgetOptions.elementAt(_selectedIndex),
//         ),
//         bottomNavigationBar: Container(
//           height: 70,
//           decoration: BoxDecoration(
//             color: AppColors.primary,
//             borderRadius: BorderRadius.circular(80),
//             boxShadow: [
//               BoxShadow(
//                 blurRadius: 20,
//                 color: Colors.black.withOpacity(.1),
//               ),
//             ],
//           ),
//           child: SafeArea(
//             child: Padding(
//               padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
//               child: GNav(
//                 gap: 8,
//                 iconSize: 24,
//                 padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
//                 duration: Duration(milliseconds: 800),
//                 tabBackgroundColor: Colors.white,
//                 tabs: [
//                   GButton(
//                     icon: Icons.dashboard,
//                     text: 'DashBoard',
//                     iconColor: Colors.white,
//                   ),
//                   GButton(
//                     icon: Icons.directions_car_filled,
//                     text: 'Car Traking',
//                     iconColor: Colors.white,
//                   ),
//                   GButton(
//                     icon: Icons.assignment_add,
//                     text: 'Reward',
//                     iconColor: Colors.white,
//                   ),
//                   GButton(
//                     icon: Icons.person,
//                     text: 'Profile',
//                     iconColor: Colors.white,
//                   ),
//                 ],
//                 selectedIndex: _selectedIndex,
//                 onTabChange: (index) {
//                   setState(() {
//                     _selectedIndex = index;
//                   });
//                 },
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
//
// }

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
import 'package:classic_logistics/constants/app_colors.dart';
import 'package:classic_logistics/profileuser/profilepage.dart';
import 'driver_home_screen.dart';
import '../DriverRegistration.dart';
import '../driverbonouspage.dart';

class DriverDashboardScreen extends StatefulWidget {
  @override
  State<DriverDashboardScreen> createState() => _DriverDashboardScreenState();
}

class _DriverDashboardScreenState extends State<DriverDashboardScreen> {

  int _selectedIndex = 0;
  DateTime? _lastBackPressed;

  List<Widget> _widgetOptions = <Widget>[
    DriverHomeScreen(),
    DriverRegistrationPage(),
    DriverBonusPage(),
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
            backgroundColor: AppColors.white,
            textColor: AppColors.black,
            fontSize: 14.0,
          );
          // ScaffoldMessenger.of(context).showSnackBar(
          //   SnackBar(
          //     content: Text('Press back again to exit'),
          //     duration: Duration(seconds: 2),
          //   ),
          // );
          return false;
        }

        return true; // Exit the app
      },

      child: Scaffold(
        body: Center(
          child: _widgetOptions.elementAt(_selectedIndex),
        ),
        bottomNavigationBar: Padding(
          padding: EdgeInsets.only(bottom: 5.0, left: 4, right: 4),
          child: Container(
            height: 70,
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(80),
              boxShadow: [
                BoxShadow(
                  blurRadius: 20,
                  color: Colors.black.withOpacity(.1),
                ),
              ],
            ),
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 20),
                child: GNav(
                  gap: 8,
                  iconSize: 24,
                  padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  duration: Duration(milliseconds: 800),
                  tabBackgroundColor: Colors.white,
                  tabs: [
                    GButton(
                      icon: Icons.dashboard,
                      text: 'DashBoard',
                      iconColor: Colors.white,
                    ),
                    GButton(
                      icon: Icons.directions_car_filled,
                      text: 'Car Tracking',
                      iconColor: Colors.white,
                    ),
                    GButton(
                      icon: Icons.assignment_add,
                      text: 'Rewards',
                      iconColor: Colors.white,
                    ),
                    GButton(
                      icon: Icons.person,
                      text: 'Profile',
                      iconColor: Colors.white,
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
        ),
      ),
    );
  }
}
