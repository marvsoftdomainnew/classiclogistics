import 'package:flutter/material.dart';

class VendorVehicleRegistrationPage extends StatefulWidget {
  @override
  State<VendorVehicleRegistrationPage> createState() => _VendorVehicleRegistrationPageState();
}

class _VendorVehicleRegistrationPageState extends State<VendorVehicleRegistrationPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        iconTheme: IconThemeData(
          color: Colors.white
        ),
          backgroundColor:Color.fromRGBO(45, 60, 99,2),
          centerTitle: true,
          title: Text('Vendor Vehicle Registration',style: TextStyle(fontWeight: FontWeight.bold,color: Colors.white),)),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildTextField('Vehicle Number'),
              _buildTextField('Vendor Name'),
              _buildTextField('Contact Number'),
              _buildTextField('Alternate Contact Number'),
              _buildTextField('Fix Cost'),
              _buildTextField('Fix Time (12hrs/24hrs)'),
              _buildTextField('Mileage'),
              _buildTextField('Per Trip Cost'),
              _buildTextField('Client'),
              _buildTextField('Vehicle Segment'),
              _buildTextField('Payment Conditions'),
              _buildTextField('All Vehicle (Details)'),
              SizedBox(height: 20),
              Center(child: ElevatedButton(onPressed: () {}, child: Text('Register Vehicle'))),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(String label) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.0),
      child: TextField(
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12)
          ),
        ),
      ),
    );
  }
}