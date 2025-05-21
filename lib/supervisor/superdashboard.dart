import 'package:flutter/material.dart';
import 'package:logisticdriverapplication/supervisor/emergency.dart';
import 'package:logisticdriverapplication/supervisor/managesetting.dart';
import 'package:logisticdriverapplication/supervisor/vehicleregister.dart';
import 'package:logisticdriverapplication/supervisor/vendorlist.dart';
import 'vechileservicepage.dart';

class DashboardScreen extends StatelessWidget {
  final int totalVehicles = 5; // Example: Fetch from API
  final int totalVendors = 3; // Example: Fetch from API

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        iconTheme: IconThemeData(color: Colors.white),
        backgroundColor: Color.fromRGBO(45, 60, 99, 1),
        title: Text("Dashboard", style: TextStyle(color: Colors.white)),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            _buildStatisticsCards(),
            SizedBox(height: 16),
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                children: [
                  _buildDashboardCard(
                    context,
                    icon: Icons.car_repair,
                    title: "Service Your Vehicle",
                    subtitle: "Book a service appointment for your vehicle.",
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => VehicleServicePage()),
                      );
                    },
                  ),
                  _buildDashboardCard(
                    context,
                    icon: Icons.history,
                    title: "Old Service Details",
                    subtitle: "View the history of your vehicle's services.",
                    onTap: () {
                      // Navigate to old service details page
                    },
                  ),
                  _buildDashboardCard(
                    context,
                    icon: Icons.local_shipping,
                    title: "Vehicle Onboarding",
                    subtitle: "View all your registered vehicles.",
                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context)=>VehicleOnboardingsupervisor()));
                    },
                  ),
                  _buildDashboardCard(
                    context,
                    icon: Icons.business,
                    title: "Vehicle List",
                    subtitle: "Check available service vendors.",
                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context)=>VendorListPage()));
                    },
                  ),
                  _buildDashboardCard(
                    context,
                    icon: Icons.settings,
                    title: "Manage Settings",
                    subtitle: "Update application settings and preferences.",
                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context)=>ManageSettingsPage()));
                    },
                  ),
                  _buildDashboardCard(
                    context,
                    icon: Icons.logout,
                    title: "Logout",
                    subtitle: "Sign out from your account.",
                    onTap: () => _showLogoutDialog(context),
                  ),
                  _buildDashboardCard(
                    context,
                    icon: Icons.emergency,
                    title: "Emergency",
                    subtitle: "Emergency Vehicle",
                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context)=>EmergencyTripPage()));

                    }
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Builds the statistics cards for vehicle & vendor count
  Widget _buildStatisticsCards() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildStatsCard("Total Vehicles", totalVehicles, Icons.directions_car, Colors.blue),
        _buildStatsCard("Total Vendors", totalVendors, Icons.business, Colors.orange),
      ],
    );
  }

  /// Generic Stats Card
  Widget _buildStatsCard(String title, int count, IconData icon, Color color) {
    return Expanded(
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        elevation: 5,
        color: color.withOpacity(0.1),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Icon(icon, size: 40, color: color),
              SizedBox(height: 8),
              Text(
                count.toString(),
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: color),
              ),
              Text(title, style: TextStyle(fontSize: 14, color: Colors.black87)),
            ],
          ),
        ),
      ),
    );
  }

  /// Generic Dashboard Card
  Widget _buildDashboardCard(BuildContext context,
      {required IconData icon, required String title, required String subtitle, required VoidCallback onTap}) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16.0),
      ),
      elevation: 5,
      color: Colors.white,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16.0),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 40, color: Colors.blueAccent),
              SizedBox(height: 12),
              Text(
                title,
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.black87),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 8),
              Text(
                subtitle,
                style: TextStyle(fontSize: 12, color: Colors.grey),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Logout Confirmation Dialog
  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("Confirm Logout"),
        content: Text("Are you sure you want to logout?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text("Cancel"),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              Navigator.pop(context);
            },
            child: Text("Logout", style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}
