import 'package:flutter/material.dart';
import 'package:logisticdriverapplication/widget/appbarcutom.dart';

class AppVersionPage extends StatefulWidget {
  @override
  State<AppVersionPage> createState() => _AppVersionPageState();
}

class _AppVersionPageState extends State<AppVersionPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'App Version', leading: Icon(Icons.arrow_back_outlined)),
      body: Center(
        child: Text('App Version: 0.1', style: TextStyle(fontSize: 18)),
      ),
    );
  }
}