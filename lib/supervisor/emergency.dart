import 'package:flutter/material.dart';

class EmergencyTripPage extends StatefulWidget {
  @override
  _EmergencyTripPageState createState() => _EmergencyTripPageState();
}

class _EmergencyTripPageState extends State<EmergencyTripPage> {
  final TextEditingController vehicleNumberController = TextEditingController();
  final TextEditingController startLocationController = TextEditingController();
  final TextEditingController endLocationController = TextEditingController();

  void _submitEmergencyTrip() {
    if (vehicleNumberController.text.isNotEmpty &&
        startLocationController.text.isNotEmpty &&
        endLocationController.text.isNotEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Emergency Trip Submitted Successfully!")),
      );
      // API Call or Save trip logic here

      vehicleNumberController.clear();
      startLocationController.clear();
      endLocationController.clear();
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Please fill all details!")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        iconTheme: IconThemeData(
          color: Colors.white
        ),
        title: Text("Emergency Trip Entry", style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.redAccent,
      ),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: vehicleNumberController,
              decoration: InputDecoration(labelText: "Vehicle Number", border: OutlineInputBorder()),
            ),
            SizedBox(height: 10),
            TextField(
              controller: startLocationController,
              decoration: InputDecoration(labelText: "Start Location", 
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12)
                  )),
            ),
            SizedBox(height: 10),
            TextField(
              controller: endLocationController,
              decoration: InputDecoration(labelText: "End Location",
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12)

                  )),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: _submitEmergencyTrip,
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              child: Text("Submit Emergency Trip",style: TextStyle(color: Colors.white),),
            ),
          ],
        ),
      ),
    );
  }
}
