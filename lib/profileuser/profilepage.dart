import 'package:classic_logistics/constants/api_constants.dart';
import 'package:classic_logistics/profileuser/accountpage.dart';
import 'package:classic_logistics/profileuser/privacypolicypage.dart';
import 'package:classic_logistics/viewmodels/profile_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import '../views/auth/driver_login_screen.dart';
import '../widget/appbarcutom.dart';
import 'Help&support.dart';
import 'appversion.dart';
import 'editprofilepage.dart';
import 'feedbackpage.dart';

class ProfilePage extends StatefulWidget {
  @override
  _ProfilePageState createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final ProfileController _controller = Get.put(ProfileController());

  @override
  void initState() {
    super.initState();
    _controller.fetchProfile();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'Profile', leading: Icon(Icons.arrow_back)),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Profile Header
            Obx(() {
              final profile = _controller.profileData.value;

              if (profile == null) {
                return Center(child: Text('Loading profile...'));
              }
              print(
                  'Profile image URL: ${ApiConstants.baseUrl}/${profile.image}');

              return Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.vertical(
                    bottom: Radius.circular(20),
                  ),
                ),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 50,
                      backgroundImage: profile.image.isNotEmpty
                          ? NetworkImage(
                              'https://classictrans.in/storage/${profile.image}')
                          : null,
                      child: profile.image.isEmpty
                          ? Icon(Icons.person, size: 40)
                          : null,
                    ),
                    SizedBox(width: 16),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          profile.name,
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),
                        SizedBox(height: 5),
                        Text(
                          profile.email,
                          style: TextStyle(color: Colors.black),
                        ),
                        SizedBox(height: 5),
                        Text(
                          '+91 ${profile.mobile}',
                          style: TextStyle(color: Colors.black),
                        ),
                      ],
                    ),
                  ],
                ),
              );
            }),

            // Profile Options
            SizedBox(height: 20),
            _buildProfileOption(
              icon: Icons.edit,
              title: 'Edit Profile (प्रोफ़ाइल)',
              subtitle: 'Change your name, email, or phone number',
              onTap: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (context) => EditProfilePage()));
              },
            ),
            _buildProfileOption(
              icon: Icons.feedback,
              title: 'Feedback (प्रतिक्रिया)',
              subtitle: 'Tell us about your experience',
              onTap: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (context) => FeedbackPage()));
              },
            ),
            _buildProfileOption(
              icon: Icons.account_balance,
              title: 'Back Account',
              subtitle: 'Manage notifications and preferences',
              onTap: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (context) => BankAccountPage()));
              },
            ),
            _buildProfileOption(
              icon: Icons.privacy_tip,
              title: 'Privacy Policy',
              subtitle: 'Manage notifications and preferences',
              onTap: () {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => PrivacyPolicyPage()));
              },
            ),
            _buildProfileOption(
              icon: Icons.mobile_friendly,
              title: 'App Version',
              subtitle: 'Manage notifications and preferences',
              onTap: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (context) => AppVersionPage()));
              },
            ),
            _buildProfileOption(
              icon: Icons.help,
              title: 'Help Center (सहायता केंद्र)',
              subtitle: 'Get support or view our privacy policy',
              onTap: () {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => HelpAndSupportPage()));
              },
            ),

            // Logout Button
            SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 80),
              child: ElevatedButton(
                onPressed: () {
                  _showLogoutConfirmation(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  padding: EdgeInsets.symmetric(vertical: 15),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.logout,
                      color: Colors.white,
                    ),
                    SizedBox(width: 10),
                    Text(
                      'Logout',
                      style: TextStyle(color: Colors.white),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Build a single profile option
  Widget _buildProfileOption({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: Colors.blueAccent.withOpacity(0.2),
        child: Icon(
          icon,
          color: Color.fromRGBO(45, 60, 99, 2),
        ),
      ),
      title: Text(title, style: TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Text(subtitle),
      onTap: onTap,
    );
  }

  // Show logout confirmation dialog
  void _showLogoutConfirmation(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('Logout'),
          content: Text('Are you sure you want to logout?'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                // Navigator.push(
                //     context,
                //     MaterialPageRoute(
                //         builder: (context) => DriverLoginScreen()));
              },
              child: Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (context) => DriverLoginScreen()),
                  (route) => false,
                );
                // Go to WelcomePage
              },
              style:
                  ElevatedButton.styleFrom(backgroundColor: Colors.redAccent),
              child: Text(
                'Logout',
                style: TextStyle(color: Colors.white),
              ),
            ),
          ],
        );
      },
    );
  }
}
