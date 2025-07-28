import 'dart:convert';

import 'package:classic_logistics/constants/app_colors.dart';
import 'package:classic_logistics/constants/app_keys.dart';
import 'package:classic_logistics/repository/supervisor%20repo/vehicle_and_vendor_repo.dart';
import 'package:classic_logistics/roots/app_routes.dart';
import 'package:classic_logistics/services/sharedpreferences_service.dart';
import 'package:classic_logistics/supervisor/supervisor_views/supervisor_profile.dart';
import 'package:classic_logistics/viewmodeles/supervisor_viewmodels/supervisor_profile_controller.dart';
import 'package:classic_logistics/viewmodeles/supervisor_viewmodels/vehicle_and_vendor_controller.dart';
import 'package:flutter/material.dart';
import 'package:classic_logistics/supervisor/supervisor_views/supervisor_vendorlist.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class SupervisorDashboard extends StatefulWidget {
  @override
  State<SupervisorDashboard> createState() => _SupervisorDashboardState();
}

class _SupervisorDashboardState extends State<SupervisorDashboard> {
  final VehicleAndVendorController vehicleandvendorController =
      Get.put(VehicleAndVendorController());

  int _selectedIndex = 0;
  DateTime? _lastBackPressed;
  final SupervisorProfileController _controller =
      Get.put(SupervisorProfileController());
  String supervisorName = '';

  final int totalVehicles = 5;
  final int totalVendors = 3;

  @override
  void initState() {
    super.initState();
    _loadSupervisorName();
  }

  Future<void> _loadSupervisorName() async {
    final prefs = await SharedPreferencesService.getInstance();
    final userJson = prefs.getString(AppKeys.userData);

    if (userJson != null) {
      final userMap = jsonDecode(userJson);
      setState(() {
        supervisorName = userMap['name'] ?? '';
      });
    }
  }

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
          return false;
        }

        return true;
      },
      child: Scaffold(
          backgroundColor: AppColors.white,
          body: SafeArea(
            child: Stack(
              children: [
                Column(
                  children: [
                    Stack(
                      children: [
                        Container(
                          height: 600,
                          width: double.infinity,
                          child: Stack(
                            children: [
                              Image.asset(
                                'lib/assets/images/parcelbanner.gif',
                                fit: BoxFit.cover,
                                height: 280,
                                width: double.infinity,
                              ),
                              Container(
                                height: 900,
                                width: double.infinity,
                                color: Colors.black
                                    .withOpacity(0.6), // <-- black overlay
                              ),
                            ],
                          ),
                        ),
                        Positioned(
                          top: 15,
                          right: -10,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(right: 20.0),
                                child: GestureDetector(
                                  onTap: () {
                                    Get.to(() =>
                                        SupervisorProfilePage()); // ← Correct navigation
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
                        ),
                        Positioned(
                          top: 200,
                          left: 10,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("WELCOME ! \n$supervisorName",
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold)),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                Positioned(
                  top: 280,
                  left: 0,
                  right: 0,
                  bottom: 0,
                  child: Container(
                    padding: EdgeInsets.only(
                        top: 30, left: 20, right: 20, bottom: 10),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius:
                          BorderRadius.vertical(top: Radius.circular(40)),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.2),
                          blurRadius: 10,
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        _buildStatisticsCards(),
                        SizedBox(height: 10),
                        Expanded(
                          child: GridView.count(
                            crossAxisCount: 2,
                            crossAxisSpacing: 16,
                            mainAxisSpacing: 16,
                            children: [
                              // _buildDashboardCard(
                              //   context,
                              //   icon: Icons.local_shipping,
                              //   title: "Vehicle Onboarding",
                              //   subtitle: "Registered vehicles list.",
                              //   onTap: () {
                              //     setState(() => _selectedIndex = 2);
                              //     Navigator.push(
                              //       context,
                              //       MaterialPageRoute(
                              //           builder: (_) => VehicleOnboarding()),
                              //     );
                              //   },
                              // ),
                              _buildDashboardCard(
                                context,
                                icon: Icons.business,
                                title: "Vendor List",
                                subtitle: "Available service vendors.",
                                onTap: () {
                                  setState(() => _selectedIndex = 3);
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (_) => VendorListPage()),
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
                              _buildDashboardCard(
                                context,
                                icon: Icons.shopping_cart_checkout,
                                title: "Create Order",
                                subtitle: "View your orders.",
                                onTap: () {
                                  setState(() => _selectedIndex = 4);
                                  Get.toNamed(AppRoutes.supervisorCreateOrders);
                                },
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                )
              ],
            ),
          )),
    );
  }

  Widget _buildStatisticsCards() {
    return Obx(
      () => Row(
        children: [
          Expanded(
            child: _buildStatsCard(
                "Total Vehicles",
                vehicleandvendorController.totalVehicle.value,
                Icons.local_shipping,
                Colors.indigo),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: _buildStatsCard(
                "Total Vendors",
                vehicleandvendorController.totalVendor.value,
                Icons.business,
                Colors.deepOrange),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsCard(String title, int count, IconData icon, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 0.0, horizontal: 8.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 28, color: color), // ↓ Reduced from 36
          const SizedBox(height: 6),
          Text(
            '$count',
            style: TextStyle(
                fontSize: 20, // ↓ Reduced from 24
                fontWeight: FontWeight.bold,
                color: color),
          ),
          Text(
            title,
            style:
                const TextStyle(fontSize: 12, color: Colors.black87), // ↓ font
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildDashboardCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: onTap,
      child: Material(
        color: Colors.white,
        elevation: 2, // <-- Elevation added here
        shadowColor: Colors.black.withOpacity(1),
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircleAvatar(
                radius: 22,
                backgroundColor: Colors.indigoAccent.withOpacity(0.15),
                child: Icon(icon, size: 25, color: Colors.indigoAccent),
              ),
              const SizedBox(height: 10),
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 6),
              Text(
                subtitle,
                style: const TextStyle(
                  color: Colors.grey,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
