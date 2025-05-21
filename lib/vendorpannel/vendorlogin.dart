import 'package:flutter/material.dart';
import 'package:logisticdriverapplication/vendorpannel/Dashboardscreen.dart';
import 'createaccountpage.dart';


class LoginScreenVendor extends StatefulWidget {
  const LoginScreenVendor({super.key});

  @override
  State<LoginScreenVendor> createState() => _LoginScreenVendorState();
}

class _LoginScreenVendorState extends State<LoginScreenVendor> {
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool _SecurePassword = true;

  // 9876543210

  // Static login credentials
  final String correctPhone = "1234567890";
  final String correctPassword = "vendor@123";


  void _login() {
    if (_formKey.currentState!.validate()) {
      if (_phoneController.text == correctPhone && _passwordController.text == correctPassword) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Login Successful!')),
        );
            Navigator.push(context,MaterialPageRoute(builder: (context)=>HomePage()));
        // Navigate to vendor dashboard (Replace with actual screen)
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Invalid phone number or password')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: SingleChildScrollView(
              child: Form(
                key: _formKey,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(child: Image.asset('lib/assets/images/vendor.png')),
                    SizedBox(
                      height: 20,
                    ),
                    const Text(
                      "LOGIN TO CONTINUE",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 28,
                        color: Colors.blueAccent,
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      'Please enter your phone number and password to login.',
                      style: TextStyle(fontSize: 16, color: Colors.black54),
                    ),
                    const SizedBox(height: 30),
                    TextFormField(
                      maxLength: 10,
                      controller: _phoneController,
                      keyboardType: TextInputType.phone,
                      decoration: InputDecoration(
                        prefixIcon: Icon(Icons.person),
                        hintText: "Enter Phone Number",
                        labelText: "Phone number",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                    // const SizedBox(height: 20),
                    TextFormField(
                      controller: _passwordController,
                      obscureText: _SecurePassword,
                      decoration: InputDecoration(
                        hintText: "Password",
                        labelText: "Password",
                        prefixIcon: Icon(Icons.lock,),
                        suffixIcon: toggelPassword(),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                    Center(child: TextButton(onPressed: (){
                      Navigator.push(context,MaterialPageRoute(builder: (context)=>RegisterScreenVendor()));
                    }, child: Text("Create Account"))),
                    Center(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue
                        ),
                        onPressed: _login,
                        child: const Text("Vendor Login (वेंडर लॉगिन)",style: TextStyle(color: Colors.white),),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
  Widget toggelPassword(){
    return IconButton(onPressed: (){
      setState(() {
        _SecurePassword = !_SecurePassword;

      });
    }, icon: _SecurePassword ?
    Icon(Icons.visibility_off):Icon(Icons.visibility));
  }
}


