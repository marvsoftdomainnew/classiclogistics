import 'package:flutter/material.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
import 'package:logisticdriverapplication/screens/Dasbaord%20screen.dart';
import 'package:logisticdriverapplication/screens/DriverRegistration.dart';
import 'package:logisticdriverapplication/profileuser/profilepage.dart';

import '../screens/driverbonouspage.dart';



class Welcome extends StatefulWidget {
  @override
  State<Welcome> createState() => _WelcomeState();
}

class _WelcomeState extends State<Welcome> {
  int _selectedIndex = 0;
  List<Widget> _widgetOptions = <Widget>[

    LogisticsDashboard(),
    DriverRegistrationPage(),
    DriverBonusPage(),
    ProfilePage(),

  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: _widgetOptions.elementAt(_selectedIndex),
      ),
      bottomNavigationBar: Container(
        height: 50,
        decoration: BoxDecoration(
          color:               Color.fromRGBO(45, 60, 99,2),

          borderRadius: BorderRadius.circular(10),
          boxShadow: [
            BoxShadow(
              blurRadius: 20,
              color: Colors.black.withOpacity(.1),
            ),
          ],
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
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
                  text: 'Car Traking',
                  iconColor: Colors.white,
                ),
                GButton(
                  icon: Icons.assignment_add,
                  text: 'Reward',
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
    );
  }
}
