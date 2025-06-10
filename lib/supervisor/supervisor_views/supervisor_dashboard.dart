import 'package:classic_logistics/constants/app_colors.dart';
import 'package:classic_logistics/roots/app_routes.dart';
import 'package:classic_logistics/supervisor/supervisor_views/supervisor_order_list.dart';
import 'package:classic_logistics/supervisor/supervisor_views/supervisor_profile.dart';
import 'package:classic_logistics/supervisor/vehicle_onboarding.dart';
import 'package:classic_logistics/viewmodeles/supervisor_viewmodels/supervisor_profile_controller.dart';
import 'package:flutter/material.dart';
import 'package:classic_logistics/supervisor/vendorlist.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class SupervisorDashboard extends StatefulWidget {
  @override
  State<SupervisorDashboard> createState() => _SupervisorDashboardState();
}

class _SupervisorDashboardState extends State<SupervisorDashboard> {
  int _selectedIndex = 0;
  DateTime? _lastBackPressed;
  final SupervisorProfileController _controller =
      Get.put(SupervisorProfileController());

  final int totalVehicles = 5;
  final int totalVendors = 3;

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

        return true;
      },
      child: Scaffold(
        backgroundColor: AppColors.white,
        appBar: AppBar(
          backgroundColor: AppColors.darkPrimary,
          automaticallyImplyLeading: false,
          title: const Text("Supervisor Dashboard",
              style: TextStyle(color: Colors.white)),
          centerTitle: true,
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: 20.0),
              child: GestureDetector(
                onTap: () {
                  Get.to(() => SupervisorProfilePage()); // ← Correct navigation
                },
                child: Container(
                  padding: const EdgeInsets.all(7),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(1),
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.white.withOpacity(1),
                        blurRadius: 1,
                      ),
                    ],
                  ),
                  child: const Icon(
                    Icons.person,
                    // size: 28,
                    color: AppColors.appbarcolor,
                  ),
                ),
              ),
            ),
          ],
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              _buildStatisticsCards(),
              const SizedBox(height: 20),
              Expanded(
                child: GridView.count(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  children: [
                    // _buildDashboardCard(
                    //   context,
                    //   icon: Icons.car_repair,
                    //   title: "Service Vehicle",
                    //   subtitle: "Book service appointments.",
                    //   onTap: () {
                    //     setState(() => _selectedIndex = 1);
                    //     Navigator.push(
                    //       context,
                    //       MaterialPageRoute(
                    //           builder: (_) => VehicleServicePage()),
                    //     );
                    //   },
                    // ),
                    // _buildDashboardCard(
                    //   context,
                    //   icon: Icons.history,
                    //   title: "Service History",
                    //   subtitle: "View past services.",
                    //   onTap: () {
                    //     // Handle Service History
                    //   },
                    // ),
                    _buildDashboardCard(
                      context,
                      icon: Icons.local_shipping,
                      title: "Vehicle Onboarding",
                      subtitle: "Registered vehicles list.",
                      onTap: () {
                        setState(() => _selectedIndex = 2);
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => VehicleOnboarding()),
                        );
                      },
                    ),
                    _buildDashboardCard(
                      context,
                      icon: Icons.business,
                      title: "Vendor List",
                      subtitle: "Available service vendors.",
                      onTap: () {
                        setState(() => _selectedIndex = 3);
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => VendorListPage()),
                        );
                      },
                    ),
                    _buildDashboardCard(
                      context,
                      icon: Icons.list_alt_outlined,
                      title: "Order List",
                      subtitle: "View your orders.",
                      onTap: () {
                        setState(() => _selectedIndex = 4);
                        Get.toNamed(AppRoutes.supervisorOrderlist);
                      },
                    ),
                    // _buildDashboardCard(
                    //   context,
                    //   icon: Icons.emergency_share,
                    //   title: "Emergency",
                    //   subtitle: "Emergency vehicle use.",
                    //   onTap: () {
                    //     setState(() => _selectedIndex = 5);
                    //     Navigator.push(
                    //       context,
                    //       MaterialPageRoute(
                    //           builder: (_) => EmergencyTripPage()),
                    //     );
                    //   },
                    // ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatisticsCards() {
    return Row(
      children: [
        Expanded(
          child: _buildStatsCard("Total Vehicles", totalVehicles,
              Icons.local_shipping, Colors.indigo),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildStatsCard(
              "Total Vendors", totalVendors, Icons.business, Colors.deepOrange),
        ),
      ],
    );
  }

  Widget _buildStatsCard(String title, int count, IconData icon, Color color) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 3,
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(18.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 36, color: color),
            const SizedBox(height: 10),
            Text('$count',
                style: TextStyle(
                    fontSize: 24, fontWeight: FontWeight.bold, color: color)),
            Text(title,
                style: const TextStyle(fontSize: 14, color: Colors.black87)),
          ],
        ),
      ),
    );
  }

  Widget _buildDashboardCard(BuildContext context,
      {required IconData icon,
      required String title,
      required String subtitle,
      required VoidCallback onTap}) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.0)),
      elevation: 4,
      color: Colors.white,
      child: InkWell(
        borderRadius: BorderRadius.circular(16.0),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 40, color: Colors.indigoAccent),
              const SizedBox(height: 12),
              Text(
                title,
                style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                subtitle,
                style: const TextStyle(fontSize: 12, color: Colors.grey),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Confirm Logout"),
        content: const Text("Are you sure you want to logout?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              _controller.supervisorlogout();
            },
            child: const Text("Logout", style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}
