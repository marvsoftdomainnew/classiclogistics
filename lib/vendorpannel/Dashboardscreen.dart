import 'package:flutter/material.dart';
import 'package:logisticdriverapplication/vendorpannel/profilevendor.dart';
import 'package:logisticdriverapplication/vendorpannel/vendorvehicle.dart';

import 'Historoyvendorlist.dart';

class HomePage extends StatelessWidget {
  final List<Map<String, dynamic>> menuItems = [
    {'title': 'Vendor Vehicle Registration', 'icon': Icons.car_repair, 'page': VendorVehicleRegistrationPage()},
    {'title': 'Vehicle Registration History', 'icon': Icons.history, 'page': VehicleHistoryPage()},
    {'title': 'Vendor Profile', 'icon': Icons.person, 'page': Vendorprofile()},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        iconTheme: IconThemeData(
          color: Colors.transparent
        ),
          backgroundColor:Color.fromRGBO(45, 60, 99,2),
          centerTitle: true,
          title: Text('Vendor Dashboard',style: TextStyle(color: Colors.white),)),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
          ),
          itemCount: menuItems.length,
          itemBuilder: (context, index) {
            return _buildGridItem(context, menuItems[index]);
          },
        ),
      ),
    );
  }

  Widget _buildGridItem(BuildContext context, Map<String, dynamic> item) {
    return GestureDetector(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (context) => item['page']));
      },
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(item['icon'], size: 50, color: Colors.blue),
            SizedBox(height: 10),
            Text(
              item['title'],
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}



