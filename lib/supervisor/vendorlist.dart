import 'package:classic_logistics/constants/app_colors.dart';
import 'package:flutter/material.dart';

class VendorListPage extends StatelessWidget {
  final List<Map<String, dynamic>> vendors = [
    {
      "name": "ABC Motors",
      "vehicles": [
        {"number": "ABC-123", "type": "Truck"},
        {"number": "XYZ-789", "type": "Bus"}
      ]
    },
    {
      "name": "XYZ Autos",
      "vehicles": [
        {"number": "LMN-456", "type": "Car"}
      ]
    },
    {
      "name": "Quick Service",
      "vehicles": [
        {"number": "PQR-987", "type": "Truck"},
        {"number": "TUV-654", "type": "Car"},
        {"number": "GHJ-321", "type": "Bus"}
      ]
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        iconTheme: IconThemeData(
          color: Colors.white
        ),
        title: Text("Vendor List", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: AppColors.appbarcolor,
      ),
      body: ListView.builder(
        padding: EdgeInsets.all(8.0),
        itemCount: vendors.length,
        itemBuilder: (context, index) {
          var vendor = vendors[index];
          int totalVehicles = vendor["vehicles"].length;

          return Card(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            elevation: 4,
            child: ExpansionTile(
              title: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    vendor["name"],
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 4),
                  Text(
                    "Total Vehicles: $totalVehicles",
                    style: TextStyle(fontSize: 14, color: Colors.grey),
                  ),
                ],
              ),
              children: vendor["vehicles"]
                  .map<Widget>((vehicle) => ListTile(
                leading: Icon(
                  vehicle["type"] == "Truck"
                      ? Icons.local_shipping
                      : vehicle["type"] == "Bus"
                      ? Icons.directions_bus
                      : Icons.directions_car,
                  color: Colors.blue,
                ),
                title: Text(vehicle["number"], style: TextStyle(fontSize: 16)),
                subtitle: Text("Type: ${vehicle["type"]}", style: TextStyle(color: Colors.grey)),
              ))
                  .toList(),
            ),
          );
        },
      ),
    );
  }
}
