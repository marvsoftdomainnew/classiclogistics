
import 'package:flutter/material.dart';

class VehicleHistoryPage extends StatefulWidget {
  @override
  State<VehicleHistoryPage> createState() => _VehicleHistoryPageState();
}

class _VehicleHistoryPageState extends State<VehicleHistoryPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          iconTheme: IconThemeData(
              color: Colors.white
          ),
          backgroundColor:Color.fromRGBO(45, 60, 99,2),
          centerTitle: true,
          title: Text('Vehicle Registration History',style: TextStyle(fontWeight: FontWeight.bold,color: Colors.white),)),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: ListView(
          children: [
            _buildHistoryTile('ABC1234', '01-Jan-2024'),
            _buildHistoryTile('XYZ5678', '15-Feb-2024'),
          ],
        ),
      ),
    );
  }

  Widget _buildHistoryTile(String vehicle, String date) {
    return Card(
      elevation: 3,
      margin: EdgeInsets.symmetric(vertical: 8.0),
      child: ListTile(
        title: Text('Vehicle: $vehicle', style: TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text('Registered on: $date'),
        trailing: Icon(Icons.directions_car),
      ),
    );
  }
}