import 'package:flutter/material.dart';
import 'package:logisticdriverapplication/menupage/menupage.dart';

class LogisticsDashboard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Menupage(),
      appBar: AppBar(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            bottomRight: Radius.circular(30),
              bottomLeft:Radius.circular(30)
          )
        ),
        iconTheme: IconThemeData(color: Colors.white),
        backgroundColor: Color.fromRGBO(45, 60, 99, 1),
        title: Center(
          child: const Text(
            'Logistics Dashboard \n (लॉजिस्टिक्स डैशबोर्ड)',
            style: TextStyle(color: Colors.white),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Driver of the Month Section
              _buildDriverOfTheMonthSection(),

              const SizedBox(height: 16),

              // Welcome Section
              Text(
                'Welcome (स्वागत है) \n Ramesh',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),

              // KPIs Section
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildKpiCard('Total Shipments', '120', Colors.blue),
                  _buildKpiCard('Completed', '95', Colors.green),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildKpiCard('Tata', '10 Fleet', Colors.yellowAccent),
                  _buildKpiCard('Fuel', '10%', Colors.red),
                ],
              ),
              const SizedBox(height: 16),

              // Shipment Summary
              Text(
                'Recent Shipments',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              _buildShipmentList(),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }

  // Driver of the Month Widget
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

  // KPI Card Widget
  Widget _buildKpiCard(String title, String value, Color color) {
    return Expanded(
      child: Card(
        color: color.withOpacity(0.1),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            children: [
              Text(
                value,
                style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: color),
              ),
              Text(
                title,
                style: TextStyle(fontSize: 16, color: Colors.black87),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Shipment List Widget
  Widget _buildShipmentList() {
    return Column(
      children: List.generate(
        3,
            (index) => Card(
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: index % 2 == 0 ? Colors.green : Colors.orange,
              child: Icon(Icons.local_shipping, color: Colors.white),
            ),
            title: Text('Shipment #${index + 1}'),
            subtitle: Text(index % 2 == 0 ? 'Delivered' : 'In Progress'),
            trailing: Icon(Icons.chevron_right),
          ),
        ),
      ),
    );
  }
}
