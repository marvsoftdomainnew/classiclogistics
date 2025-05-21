import 'package:flutter/material.dart';
import 'package:logisticdriverapplication/menupage/HRMSmodule.dart';
import 'package:logisticdriverapplication/menupage/driverassetspage.dart';
import 'package:logisticdriverapplication/menupage/m-parivahan.dart';
import '../views/auth/driver_login_screen.dart';
import '../views/DriverRegistration.dart';
import 'advancepayment.dart';
import 'vehicleonboarding.dart';

class Menupage extends StatefulWidget {
  const Menupage({super.key});

  @override
  State<Menupage> createState() => _MenupageState();
}

class _MenupageState extends State<Menupage> {
  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        children: [
          DrawerHeader(
            decoration: BoxDecoration(
              color: Color.fromRGBO(45, 60, 99, 2),
            ),
            child: Column(
              // mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  radius: 50,
                  child: Icon(
                    Icons.person,
                    size: 60,
                  ),
                  // backgroundImage: AssetImage('assets/classic.png'),
                ),
                Text('Logistics',
                    style: TextStyle(color: Colors.white, fontSize: 24)),
              ],
            ),
          ),
          ListTile(
            title: Text('Driver Registration \n(चालक पंजीकरण)'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => DriverRegistrationPage()),
              );
            },
          ),

          ListTile(
            title: Text('Vehicle Onboarding \n (वाहन ऑनबोर्डिंग)'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => VehicleOnboarding()),
              );
            },
          ),
          ListTile(
            title: Text('VehicleHandover \n (वाहनहैंडओवर)'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => DriverAssetHandoverPage()),
              );
            },
          ),
          ListTile(
            title: Text('Advance Payment \n (अग्रिम भुगतान)'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => AdvancedPaymentAppealPage()),
              );
            },
          ),
          ListTile(
            title: Text('Check M-Parivahan \n (चेक परिवहन)'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => MParivahanScreen()),
              );
            },
          ),
          ListTile(
            title: Text('HRMS Module \n (एचआरएमएस मॉड्यूल)'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => HrmsModuleScreen()),
              );
            },
          ),
          SizedBox(
            height: 50,
          ),
          ListTile(
            title: Row(
              // mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Text('Logout \n (लॉग आउट)'),
                SizedBox(
                  width: 20,
                ),
                Icon(
                  Icons.logout,
                  color: Colors.redAccent,
                )
              ],
            ),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => DriverLoginScreen()),
              );
            },
          ),
        ],
      ),
    );
  }
}
