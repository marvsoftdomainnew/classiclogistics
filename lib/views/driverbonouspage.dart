import 'package:flutter/material.dart';
import 'package:classic_logistics/widget/custom_app_bar.dart';

class DriverBonusPage extends StatelessWidget {
  
  final List<Map<String, dynamic>> driverBonusRecords = [
    {'name': 'Pawan', 'bonus': 500, 'maintenance': 200},
    {'name': 'Aathrav', 'bonus': 800, 'maintenance': 300},
    {'name': 'Ramesh', 'bonus': 600, 'maintenance': 250},
    {'name': 'Namesh', 'bonus': 750, 'maintenance': 400},
    {'name': 'Rakesh', 'bonus': 900, 'maintenance': 500},
  ];

  @override
  Widget build(BuildContext context) {
    driverBonusRecords.sort((a, b) => b['bonus'].compareTo(a['bonus']));

    return Scaffold(
      appBar: CustomAppBar(
        title: 'Driver Bonus Records \n (ड्राइवर बोनस रिकॉर्ड)',
        // leading: IconButton(
        //   icon: Icon(Icons.arrow_back_outlined),
        //   onPressed: () {
        //     Navigator.pop(context); // or Get.back();
        //   },
        // ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Monthly Bonus Records \n (मासिक बोनस रिकॉर्ड)',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 16),
            _buildDriverOfTheMonthSection(),
            SizedBox(height: 16),
            Expanded(
              child: ListView.builder(
                itemCount: driverBonusRecords.length,
                itemBuilder: (context, index) {
                  final driver = driverBonusRecords[index];
                  return Card(
                    elevation: 5,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor: Colors.green,
                        child: Text(
                          (index + 1).toString(),
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                      title: Text(
                        driver['name'],
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      subtitle: Text(
                        'Bonus: \₹${driver['bonus']} | Maintenance: \₹${driver['maintenance']}',
                      ),
                      // trailing: Icon(
                      //   Icons.arrow_forward_ios,
                      //   size: 16,
                      // ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDriverOfTheMonthSection() {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      color: Colors.amber[50],
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            CircleAvatar(
              radius: 30,
              backgroundColor: Colors.orange,
              child: Icon(
                Icons.star,
                color: Colors.white,
                size: 30,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Driver of the Month (विजेता)',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Congratulations Ramesh! You earned a bonus of ₹5,000.',
                    style: TextStyle(fontSize: 16, color: Colors.black54),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
