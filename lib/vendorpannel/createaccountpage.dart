
import 'package:flutter/material.dart';
import 'dart:io';
import 'package:image_picker/image_picker.dart';

import 'vendorlogin.dart';

class RegisterScreenVendor extends StatefulWidget {
  const RegisterScreenVendor({super.key});

  @override
  State<RegisterScreenVendor> createState() => _RegisterScreenVendorState();
}

class _RegisterScreenVendorState extends State<RegisterScreenVendor> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _aadharController = TextEditingController();
  final TextEditingController _panController = TextEditingController();

  final _formKey = GlobalKey<FormState>();

  File? _aadharFront;
  File? _aadharBack;
  File? _panCard;
  final ImagePicker _picker = ImagePicker();

  Future<void> _pickImage(ImageSource source, Function(File) onImageSelected) async {
    final XFile? image = await _picker.pickImage(source: source);
    if (image != null) {
      setState(() {
        onImageSelected(File(image.path));
      });
    }
  }
  
  
  String? validateEmail(String?email){
    RegExp emailRegex = RegExp(r'^[a-zA-Z0-9.]+@[a-zA-Z0-9]+\.[a-zA-Z]+',
    caseSensitive: false,
    );
    final isEmailValid = emailRegex.hasMatch(email?? '');
    if(!isEmailValid){
      return 'Please enter a valid email';
    }
    return null;
  }
  

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          iconTheme: IconThemeData(
            color: Colors.transparent
          ),
            backgroundColor: Colors.blueGrey[900],
            centerTitle: true,
            title: const Text("Vendor Registration",style: TextStyle(color: Colors.white),)),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Form(
              key:_formKey,
              child: Column(
                children: [
                  TextFormField(
                      controller: _nameController,
                      decoration: InputDecoration
                        (labelText: "Name",
                          border:
                      OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12)
                      )
                      ),
                    validator: (name) => name!.length < 3?'Name should be at least 3 characters':null,
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  TextFormField(
                    keyboardType: TextInputType.emailAddress,
                      controller: _emailController,
                      decoration: InputDecoration(labelText: "Email",
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12)
                          )
                      ),
                    validator: validateEmail,),
                  SizedBox(
                    height: 20,
                  ),
                  TextField(

                    controller: _phoneController,
                      decoration: InputDecoration(
                        labelText: "Phone",
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12)
                          ),
                      ),
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  TextField(controller: _passwordController,
                      decoration: InputDecoration(labelText: "Password",
                          border:
                          OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12)
                          )
                      ),
                      obscureText: true),
                  SizedBox(
                    height: 20,
                  ),
                  TextField(
                      maxLength: 12,
                      controller: _aadharController,
                      decoration: InputDecoration(
                          labelText: "Aadhar Number",
                          border:
                          OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12)
                          ))),
                 Row(
                   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                   children: [
                     ElevatedButton(
                       style: ElevatedButton.styleFrom(
                           backgroundColor:
                           Colors.blue
                       ),
                       onPressed: () => _pickImage(ImageSource.gallery, (file) => _aadharFront = file),
                       child: Text("Upload Aadhar Front",style: TextStyle(color: Colors.white)),
                     ),
                     ElevatedButton(
                       style: ElevatedButton.styleFrom(
                           backgroundColor:
                           Colors.blue
                       ),
                       onPressed: () => _pickImage(ImageSource.gallery, (file) => _aadharBack = file),
                       child: Text("Upload Aadhar Back",style: TextStyle(color: Colors.white)),
                     ),
                   ],
                 ),
                  SizedBox(
                    height: 20,
                  ),
                  TextField(controller: _panController,
                      decoration: InputDecoration
                        (labelText: "PAN Card Number",
                          border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12)
                      ))),
                  SizedBox(
                    height: 10,
                  ),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor:
                        Colors.blue
                    ),
                    onPressed: () => _pickImage(ImageSource.gallery, (file) => _panCard = file),
                    child: Text("Upload PAN Card",style: TextStyle(color: Colors.white),),
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                        backgroundColor:
                        Colors.green
                    ),
                    onPressed: () {
                      _formKey.currentState!.validate();
                      Navigator.push(context,MaterialPageRoute(builder: (context)=>LoginScreenVendor()));
                    },
                    child: const Text("Register",style: TextStyle(color: Colors.white),),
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
