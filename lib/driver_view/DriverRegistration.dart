import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:image_picker/image_picker.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:classic_logistics/driver_view/driver_dashboard/driver_dashboard_screen.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;

import '../constants/app_colors.dart';

class DriverRegistrationPage extends StatefulWidget {
  @override
  _DriverRegistrationPageState createState() => _DriverRegistrationPageState();
}

class _DriverRegistrationPageState extends State<DriverRegistrationPage> {
  final _formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final license_numberController = TextEditingController();
  final phone_numberController = TextEditingController();
  final alternative_numberController = TextEditingController();
  final addressController = TextEditingController();
  final working_experienceController = TextEditingController();
  final date_of_birthController = TextEditingController();

  XFile? _driverPhoto;
  XFile? _licensePhoto;
  XFile? _aadharPhoto;
  bool _termsAccepted = false;
  late stt.SpeechToText _speech;
  bool _isListening = false;
  String? _authToken;

  @override
  void initState() {
    super.initState();
    _speech = stt.SpeechToText();
    _loadToken();
  }

  Future<void> _loadToken() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      _authToken = prefs.getString('auth_token');
    });
    print('Token Retrieved: $_authToken');
  }

  Future<void> _pickImage(ImageSource source, String type) async {
    final ImagePicker _picker = ImagePicker();
    final XFile? image = await _picker.pickImage(source: source);
    if (image != null) {
      setState(() {
        if (type == 'driver') {
          _driverPhoto = image;
        } else if (type == 'license') {
          _licensePhoto = image;
        } else if (type == 'aadhar') {
          _aadharPhoto = image;
        }
      });
    }
  }

  Future<void> _selectDate() async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1950),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      setState(() {
        date_of_birthController.text =
            "${picked.year}-${picked.month}-${picked.day}";
      });
    }
  }

  Future<void> _startListening(TextEditingController controller) async {
    bool available = await _speech.initialize();
    if (available) {
      setState(() => _isListening = true);
      _speech.listen(onResult: (val) {
        setState(() {
          controller.text = val.recognizedWords;
        });
      });
    }
  }

  Future<void> _stopListening() async {
    await _speech.stop();
    setState(() => _isListening = false);
  }

  Future<void> _registerDriver() async {
    if (!_formKey.currentState!.validate() || !_termsAccepted) {
      Fluttertoast.showToast(
        msg: 'Please fill all fields and accept terms',
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        backgroundColor: AppColors.white,
        textColor: AppColors.black,
        fontSize: 14.0,
      );
      // ScaffoldMessenger.of(context).showSnackBar(
      //   SnackBar(content: Text()),
      // );
      return;
    }

    if (_authToken == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Authentication token is missing!')),
      );
      return;
    }

    var url = Uri.parse('https://logi.wildframesbylokesh.com/api/drivers');

    var request = http.MultipartRequest('POST', url)
      ..headers['Authorization'] = 'Bearer $_authToken'
      ..fields['name'] = nameController.text
      ..fields['license_number'] = license_numberController.text
      ..fields['phone_number'] = phone_numberController.text
      ..fields['alternative_number'] = alternative_numberController.text
      ..fields['address'] = addressController.text
      ..fields['working_experience'] = working_experienceController.text
      ..fields['date_of_birth'] = date_of_birthController.text;

    if (_driverPhoto != null) {
      request.files.add(await http.MultipartFile.fromPath(
          'driver_photo', _driverPhoto!.path));
    }
    if (_licensePhoto != null) {
      request.files.add(await http.MultipartFile.fromPath(
          'license_photo', _licensePhoto!.path));
    }
    if (_aadharPhoto != null) {
      request.files.add(
          await http.MultipartFile.fromPath('adhar_photo', _aadharPhoto!.path));
    }

    print("Request Data: ${request.fields}");
    print("Request Headers: ${request.headers}");

    try {
      var response = await request.send();
      var responseBody = await response.stream.bytesToString();
      var jsonResponse = jsonDecode(responseBody);
      print('Response: $jsonResponse');

      if (response.statusCode == 201) {
        try {
          var jsonResponse = jsonDecode(responseBody);
          print('Decoded JSON Response: $jsonResponse');

          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
                content: Text(jsonResponse["message"] ??
                    'Driver registered successfully!')),
          );
          Navigator.push(context,
              MaterialPageRoute(builder: (context) => DriverDashboardScreen()));
        } catch (e) {
          print('JSON Decode Error: $e');
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
                content: Text('Success, but response is not JSON formatted')),
          );
        }
      } else {
        print('Error: ${response.statusCode}');
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content: Text(
                  'Failed to register driver. Status Code: ${response.statusCode}')),
        );
      }
    } catch (e) {
      print('Error: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('An error occurred while registering')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Driver Registration',
            style: TextStyle(color: AppColors.white)),
        backgroundColor: Colors.blue,
        iconTheme: IconThemeData(color: AppColors.white),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Padding(
              padding: EdgeInsets.only(top: 8.0),
              child: Column(
                children: [
                  _buildInputFieldWithMic('Driver Name', nameController),
                  _buildInputFieldWithMic(
                      'License Number', license_numberController),
                  _buildInputFieldWithMic(
                      'Phone Number', phone_numberController,
                      isPhone: true),
                  _buildInputFieldWithMic(
                      'Alternative Number', alternative_numberController,
                      isPhone: true),
                  _buildInputFieldWithMic('Address', addressController),
                  _buildInputFieldWithMic(
                      'Working Experience', working_experienceController),
                  _buildDateField('Date of Birth', date_of_birthController),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _buildPhotoWidget('Driver Photo', 'driver', _driverPhoto),
                      _buildPhotoWidget(
                          'License Photo', 'license', _licensePhoto),
                      _buildPhotoWidget(
                          'Aadhaar Photo', 'aadhar', _aadharPhoto),
                    ],
                  ),
                  Row(
                    children: [
                      Checkbox(
                        value: _termsAccepted,
                        onChanged: (value) =>
                            setState(() => _termsAccepted = value ?? false),
                      ),
                      Text('Accept Terms & Conditions'),
                    ],
                  ),
                  ElevatedButton(
                    onPressed: _registerDriver,
                    style:
                        ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                    child: Text('Register Driver',
                        style: TextStyle(color: Colors.white)),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildInputFieldWithMic(String label, TextEditingController controller,
      {bool isPhone = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10.0),
      child: TextFormField(
        controller: controller,
        keyboardType: isPhone ? TextInputType.phone : TextInputType.text,
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(),
          suffixIcon: IconButton(
            icon: Icon(_isListening ? Icons.mic : Icons.mic_none),
            onPressed: () =>
                _isListening ? _stopListening() : _startListening(controller),
          ),
        ),
        validator: (value) => value!.isEmpty ? 'Please enter $label' : null,
      ),
    );
  }

  Widget _buildPhotoWidget(String label, String type, XFile? photo) {
    return Column(
      children: [
        GestureDetector(
          onTap: () => _pickImage(ImageSource.camera, type),
          child: CircleAvatar(
            radius: 40,
            backgroundImage: photo != null ? FileImage(File(photo.path)) : null,
            child: photo == null ? Icon(Icons.camera_alt, size: 30) : null,
          ),
        ),
        SizedBox(height: 10),
        Text(label),
      ],
    );
  }

  Widget _buildDateField(String label, TextEditingController controller) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: TextFormField(
        controller: controller,
        readOnly: true,
        decoration:
            InputDecoration(labelText: label, border: OutlineInputBorder()),
        onTap: _selectDate,
        validator: (value) => value!.isEmpty ? 'Please select a date' : null,
      ),
    );
  }
}
