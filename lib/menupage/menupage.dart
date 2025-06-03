import 'package:classic_logistics/viewmodels/profile_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../views/auth/driver_login_screen.dart';
import '../views/DriverRegistration.dart';
import 'HRMSmodule.dart';
import 'advancepayment.dart';
import 'driverassetspage.dart';
import 'm-parivahan.dart';
import 'vehicleonboarding.dart';

class Menupage extends StatefulWidget {
  const Menupage({super.key});

  @override
  State<Menupage> createState() => _MenupageState();
}

class _MenupageState extends State<Menupage> {
  final ProfileController _controller = Get.put(ProfileController());

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        children: [
          DrawerHeader(
            decoration: BoxDecoration(
              color: Color.fromRGBO(45, 60, 99, 2),
            ),
            child: Obx(() {
              final profile = _controller.profileData.value;

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(
                    radius: 45,
                    backgroundImage: profile?.image != null &&
                            profile!.image.isNotEmpty
                        ? NetworkImage(
                            'https://classictrans.in/storage/${profile.image}')
                        : null,
                    child: (profile?.image == null || profile!.image.isEmpty)
                        ? Icon(Icons.person, size: 60)
                        : null,
                  ),
                  SizedBox(height: 8),
                  Text(
                    profile?.name ?? 'Logistics',
                    style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ],
              );
            }),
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
                MaterialPageRoute(
                    builder: (context) => DriverAssetHandoverPage()),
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
