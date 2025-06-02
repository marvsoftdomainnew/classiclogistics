// import 'package:flutter/material.dart';
// import 'package:classic_logistics/supervisor/emergency.dart';
// import 'package:classic_logistics/supervisor/managesetting.dart';
// import 'package:classic_logistics/supervisor/vehicleregister.dart';
// import 'package:classic_logistics/supervisor/vendorlist.dart';
// import 'vechileservicepage.dart';
//
// class SupervisorDashboard extends StatelessWidget {
//   final int totalVehicles = 5;
//   final int totalVendors = 3;
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         iconTheme: IconThemeData(color: Colors.white),
//         backgroundColor: Color.fromRGBO(45, 60, 99, 1),
//         title: Text("Dashboard", style: TextStyle(color: Colors.white)),
//         centerTitle: true,
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           children: [
//             _buildStatisticsCards(),
//             SizedBox(height: 16),
//             Expanded(
//               child: GridView.count(
//                 crossAxisCount: 2,
//                 crossAxisSpacing: 16,
//                 mainAxisSpacing: 16,
//                 children: [
//                   _buildDashboardCard(
//                     context,
//                     icon: Icons.car_repair,
//                     title: "Service Your Vehicle",
//                     subtitle: "Book a service appointment for your vehicle.",
//                     onTap: () {
//                       Navigator.push(
//                         context,
//                         MaterialPageRoute(builder: (context) => VehicleServicePage()),
//                       );
//                     },
//                   ),
//                   _buildDashboardCard(
//                     context,
//                     icon: Icons.history,
//                     title: "Old Service Details",
//                     subtitle: "View the history of your vehicle's services.",
//                     onTap: () {
//                       // Navigate to old service details page
//                     },
//                   ),
//                   _buildDashboardCard(
//                     context,
//                     icon: Icons.local_shipping,
//                     title: "Vehicle Onboarding",
//                     subtitle: "View all your registered vehicles.",
//                     onTap: () {
//                       Navigator.push(context, MaterialPageRoute(builder: (context)=>VehicleOnboardingsupervisor()));
//                     },
//                   ),
//                   _buildDashboardCard(
//                     context,
//                     icon: Icons.business,
//                     title: "Vehicle List",
//                     subtitle: "Check available service vendors.",
//                     onTap: () {
//                       Navigator.push(context, MaterialPageRoute(builder: (context)=>VendorListPage()));
//                     },
//                   ),
//                   _buildDashboardCard(
//                     context,
//                     icon: Icons.settings,
//                     title: "Manage Settings",
//                     subtitle: "Update application settings and preferences.",
//                     onTap: () {
//                       Navigator.push(context, MaterialPageRoute(builder: (context)=>ManageSettingsPage()));
//                     },
//                   ),
//                   _buildDashboardCard(
//                     context,
//                     icon: Icons.logout,
//                     title: "Logout",
//                     subtitle: "Sign out from your account.",
//                     onTap: () => _showLogoutDialog(context),
//                   ),
//                   _buildDashboardCard(
//                     context,
//                     icon: Icons.emergency,
//                     title: "Emergency",
//                     subtitle: "Emergency Vehicle",
//                     onTap: () {
//                       Navigator.push(context, MaterialPageRoute(builder: (context)=>EmergencyTripPage()));
//
//                     }
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   /// Builds the statistics cards for vehicle & vendor count
//   Widget _buildStatisticsCards() {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: [
//         _buildStatsCard("Total Vehicles", totalVehicles, Icons.local_shipping_outlined, Colors.blue),
//         // _buildStatsCard("Total Vendors", totalVendors, Icons.business, Colors.orange),
//       ],
//     );
//   }
//
//   /// Generic Stats Card
//   Widget _buildStatsCard(String title, int count, IconData icon, Color color) {
//     return Expanded(
//       child: Card(
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//         elevation: 1,
//         color: color.withOpacity(0.1),
//         child: Padding(
//           padding: const EdgeInsets.all(16),
//           child: Column(
//             children: [
//               Icon(icon, size: 40, color: color),
//               SizedBox(height: 8),
//               Text(
//                 count.toString(),
//                 style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: color),
//               ),
//               Text(title, style: TextStyle(fontSize: 14, color: Colors.black87)),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   /// Generic Dashboard Card
//   Widget _buildDashboardCard(BuildContext context,
//       {required IconData icon, required String title, required String subtitle, required VoidCallback onTap}) {
//     return Card(
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.circular(16.0),
//       ),
//       elevation: 5,
//       color: Colors.white,
//       child: InkWell(
//         onTap: onTap,
//         borderRadius: BorderRadius.circular(16.0),
//         child: Padding(
//           padding: const EdgeInsets.all(16.0),
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               Icon(icon, size: 40, color: Colors.blueAccent),
//               SizedBox(height: 12),
//               Text(
//                 title,
//                 style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.black87),
//                 textAlign: TextAlign.center,
//               ),
//               SizedBox(height: 8),
//               Text(
//                 subtitle,
//                 style: TextStyle(fontSize: 12, color: Colors.grey),
//                 textAlign: TextAlign.center,
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   /// Logout Confirmation Dialog
//   void _showLogoutDialog(BuildContext context) {
//     showDialog(
//       context: context,
//       builder: (context) => AlertDialog(
//         title: Text("Confirm Logout"),
//         content: Text("Are you sure you want to logout?"),
//         actions: [
//           TextButton(
//             onPressed: () => Navigator.of(context).pop(),
//             child: Text("Cancel"),
//           ),
//           TextButton(
//             onPressed: () {
//               Navigator.of(context).pop();
//               Navigator.pop(context);
//             },
//             child: Text("Logout", style: TextStyle(color: Colors.red)),
//           ),
//         ],
//       ),
//     );
//   }
// }
import 'package:classic_logistics/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:classic_logistics/supervisor/emergency.dart';
import 'package:classic_logistics/supervisor/managesetting.dart';
import 'package:classic_logistics/supervisor/vehicleregister.dart';
import 'package:classic_logistics/supervisor/vendorlist.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'vechileservicepage.dart';

class SupervisorDashboard extends StatefulWidget {
  @override
  State<SupervisorDashboard> createState() => _SupervisorDashboardState();
}

class _SupervisorDashboardState extends State<SupervisorDashboard> {
  int _selectedIndex = 0;
  DateTime? _lastBackPressed;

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
        backgroundColor: const Color(0xFFF5F7FA),
        appBar: AppBar(
          backgroundColor: const Color(0xFF2D3C63),
          automaticallyImplyLeading: false,
          title: const Text("Supervisor Dashboard",
              style: TextStyle(color: Colors.white)),
          centerTitle: true,
          actions: [
            IconButton(
              icon: const Icon(Icons.logout, color: Colors.white),
              onPressed: () => _showLogoutDialog(context),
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
                    _buildDashboardCard(
                      context,
                      icon: Icons.car_repair,
                      title: "Service Vehicle",
                      subtitle: "Book service appointments.",
                      onTap: () {
                        setState(() => _selectedIndex = 1);
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => VehicleServicePage()),
                        );
                      },
                    ),
                    _buildDashboardCard(
                      context,
                      icon: Icons.history,
                      title: "Service History",
                      subtitle: "View past services.",
                      onTap: () {
                        // Handle Service History
                      },
                    ),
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
                              builder: (_) => VehicleOnboardingsupervisor()),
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
                      icon: Icons.settings,
                      title: "Manage Settings",
                      subtitle: "Change preferences.",
                      onTap: () {
                        setState(() => _selectedIndex = 4);
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => ManageSettingsPage()),
                        );
                      },
                    ),
                    _buildDashboardCard(
                      context,
                      icon: Icons.emergency_share,
                      title: "Emergency",
                      subtitle: "Emergency vehicle use.",
                      onTap: () {
                        setState(() => _selectedIndex = 5);
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => EmergencyTripPage()),
                        );
                      },
                    ),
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
              Navigator.pop(context);
              Navigator.pop(context); // Navigate to login screen if needed
            },
            child: const Text("Logout", style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}
