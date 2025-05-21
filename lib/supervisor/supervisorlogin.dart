import 'package:flutter/material.dart';
import 'package:logisticdriverapplication/supervisor/vechileservicepage.dart';

import 'superdashboard.dart';




class Supervisorlogin extends StatefulWidget {
  @override
  _SupervisorloginState createState() => _SupervisorloginState();
}


class _SupervisorloginState extends State<Supervisorlogin> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();


  // Static credentials
  final String _staticUsername = "supervisor";
  final String _staticPassword = "password123";

  bool _isLoggedIn = false;

  void _login() {
    setState(() {
      _isLoggedIn = true;
    });
    // if (_formKey.currentState!.validate()) {
    //   if (_usernameController.text == _staticUsername &&
    //       _passwordController.text == _staticPassword) {
    //
    //     setState(() {
    //       _isLoggedIn = true;
    //     });
    //
    //   } else {
    //     ScaffoldMessenger.of(context).showSnackBar(
    //       SnackBar(
    //         content: Text("Invalid username or password"),
    //         backgroundColor: Colors.red,
    //       ),
    //     );
    //   }
    // }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        // backgroundColor: Color.fromRGBO(45, 60, 99, 2),
        body: Stack(
          children:[
            _buildBackgroundGradient(),
            Center(
            child: _isLoggedIn ? DashboardScreen() : _buildLoginForm(),
          ),
       ] ),
      ),
    );
  }
  Widget _buildBackgroundGradient() {
    return Container(
      decoration: BoxDecoration(
          image: DecorationImage(image: AssetImage("lib/assets/images/super.jpg"),
              fit: BoxFit.fitHeight
          )
      ),
    );
  }
  Widget _buildLoginForm() {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16.0),
          ),
          elevation: 8,
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    "SUPERVISOR LOGIN",
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.blueAccent,
                    ),
                  ),
                  SizedBox(height: 24),
                  TextFormField(
                    controller: _usernameController,
                    decoration: InputDecoration(
                      labelText: "Username",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12.0),
                      ),
                      prefixIcon: Icon(Icons.person),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Please enter your username";
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 16),
                  TextFormField(
                    controller: _passwordController,
                    decoration: InputDecoration(
                      labelText: "Password",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12.0),
                      ),
                      prefixIcon: Icon(Icons.lock),
                    ),
                    obscureText: true,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Please enter your password";
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 24),
                  SizedBox(
                    width: 200,
                    height: 60,
                    child: ElevatedButton(
                      onPressed: _login,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        padding: EdgeInsets.symmetric(vertical: 16),
                        // shape: RoundedRectangleBorder(
                        //   borderRadius: BorderRadius.circular(12.0),
                        // ),
                      ),
                      child: Text(
                        "Login",
                        style: TextStyle(fontSize: 20,color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}


