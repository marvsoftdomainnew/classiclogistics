import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;
import 'package:classic_logistics/constants/app_colors.dart';

class EditProfilePage extends StatefulWidget {
  @override
  _EditProfilePageState createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController _nameController;
  late TextEditingController _emailController;
  late TextEditingController _phoneController;

  late stt.SpeechToText _speech;
  bool _isListening = false;

  @override
  void initState() {
    super.initState();
    _speech = stt.SpeechToText();
    final args = Get.arguments;
    _nameController = TextEditingController(text: args['name'] ?? '');
    _emailController = TextEditingController(text: args['email'] ?? '');
    _phoneController = TextEditingController(text: args['phone'] ?? '');
  }

  void _startListening(TextEditingController controller) async {
    bool available = await _speech.initialize(
      onStatus: (val) => print('onStatus: $val'),
      onError: (val) => print('onError: $val'),
    );
    if (available) {
      setState(() => _isListening = true);
      _speech.listen(
        onResult: (val) {
          if (val.finalResult) {
            setState(() {
              controller.text = val.recognizedWords;
            });
            _stopListening();
          }
        },
      );
    }
  }

  void _stopListening() {
    setState(() => _isListening = false);
    _speech.stop();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _speech.stop();
    super.dispose();
  }

  Widget _buildTextField({
    required String label,
    required IconData icon,
    required TextEditingController controller,
    required String? Function(String?) validator,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: TextFormField(
        controller: controller,
        validator: validator,
        keyboardType: keyboardType,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon),
          suffixIcon: IconButton(
            icon: Icon(_isListening ? Icons.mic_off : Icons.mic),
            onPressed: () {
              _isListening ? _stopListening() : _startListening(controller);
            },
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        title: Text(
          "Edit Profile (प्रोफ़ाइल संपादित करें)",
          style: TextStyle(color: Colors.white),
        ),
        iconTheme: IconThemeData(color: Colors.white),
        backgroundColor: Color.fromRGBO(45, 60, 99, 2),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 25),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              _buildTextField(
                label: "Full Name",
                icon: Icons.person,
                controller: _nameController,
                validator: (value) => value == null || value.trim().isEmpty
                    ? "Name cannot be empty"
                    : null,
              ),
              _buildTextField(
                label: "Email",
                icon: Icons.email,
                controller: _emailController,
                validator: (value) => value == null || !value.contains('@')
                    ? "Enter a valid email"
                    : null,
                keyboardType: TextInputType.emailAddress,
              ),
              _buildTextField(
                label: "Phone Number",
                icon: Icons.phone,
                controller: _phoneController,
                validator: (value) => value == null ||
                        !RegExp(r'^(?:\+91)?\s?[6-9]\d{9}$').hasMatch(value)
                    ? "Enter a valid phone number"
                    : null,
                keyboardType: TextInputType.phone,
              ),
              SizedBox(height: 30),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      Fluttertoast.showToast(
                        msg: "Profile updated successfully",
                        toastLength: Toast.LENGTH_SHORT,
                        gravity: ToastGravity.BOTTOM,
                        backgroundColor: Colors.green,
                        textColor: Colors.white,
                        fontSize: 14.0,
                      );
                      Navigator.pop(context);
                    }
                  },
                  icon: Icon(Icons.save, color: AppColors.white,),
                  label: Text(
                    "Save Changes",
                    style: TextStyle(fontSize: 16, color: AppColors.white),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    padding: EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
