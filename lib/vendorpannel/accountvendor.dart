import 'package:flutter/material.dart';

class BankAccountVendor extends StatefulWidget {
  @override
  State<BankAccountVendor> createState() => _BankAccountVendorState();
}

class _BankAccountVendorState extends State<BankAccountVendor> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Bank Account Details')),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Bank Name: XYZ Bank', style: TextStyle(fontSize: 18)),
            SizedBox(height: 10),
            Text('Account Number: 1234567890', style: TextStyle(fontSize: 18)),
            SizedBox(height: 10),
            Text('IFSC Code: XYZB0001234', style: TextStyle(fontSize: 18)),
          ],
        ),
      ),
    );
  }
}