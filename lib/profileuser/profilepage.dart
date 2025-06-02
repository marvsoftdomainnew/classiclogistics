import 'package:classic_logistics/profileuser/settingpage.dart';
import 'package:flutter/material.dart';

import '../views/auth/driver_login_screen.dart';
import '../widget/appbarcutom.dart';
import 'Help&support.dart';
import 'appversion.dart';
import 'editprofilepage.dart';
import 'feedbackpage.dart';

class ProfilePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'Profile', leading: Icon(Icons.arrow_back)),

      // AppBar(
      //
      //   iconTheme: IconThemeData(color: Colors.transparent),
      //   backgroundColor: Color.fromRGBO(45, 60, 99,2),
      //   title: Center(child: Text('Profile',style: TextStyle(color: Colors.white),)),
      // ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Profile Header
            Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                // color: Color.fromRGBO(45, 60, 99,2),
                borderRadius: BorderRadius.vertical(
                  bottom: Radius.circular(20),
                ),
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 50,
                    child: Icon(
                      Icons.person,
                      size: 40,
                    ),
                    // backgroundColor: Colors.transparent,
                    // backgroundImage: AssetImage('assets/classic.png'),
                  ),
                  SizedBox(width: 16),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Adarsh',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                      SizedBox(height: 5),
                      Text(
                        'adarsh12@gmail.com',
                        style: TextStyle(color: Colors.black),
                      ),
                      SizedBox(height: 5),
                      Text(
                        '+91 8869921973',
                        style: TextStyle(color: Colors.black),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Profile Options
            SizedBox(height: 20),
            _buildProfileOption(
              icon: Icons.edit,
              title: 'Edit Profile (प्रोफ़ाइल)',
              subtitle: 'Change your name, email, or phone number',
              onTap: () {
                // Navigator.pushNamed(context, '/profilepage');
                Navigator.push(context,
                    MaterialPageRoute(builder: (context) => EditProfilePage()));
              },
            ),
            _buildProfileOption(
              icon: Icons.feedback,
              title: 'Feedback (प्रतिक्रिया)',
              subtitle: 'Tell us about your experience',
              onTap: () {
                // Navigator.pushNamed(context, '/feedback');
                Navigator.push(context,
                    MaterialPageRoute(builder: (context) => FeedbackPage()));
              },
            ),
            _buildProfileOption(
              icon: Icons.account_balance,
              title: 'Back Account',
              subtitle: 'Manage notifications and preferences',
              onTap: () {
                // Navigator.pushNamed(context, '/settings');
                Navigator.push(context,
                    MaterialPageRoute(builder: (context) => SettingsPage()));
              },
            ),
            _buildProfileOption(
              icon: Icons.privacy_tip,
              title: 'Privacy Policy',
              subtitle: 'Manage notifications and preferences',
              onTap: () {
                // Navigator.pushNamed(context, '/settings');
                Navigator.push(context,
                    MaterialPageRoute(builder: (context) => SettingsPage()));
              },
            ),
            _buildProfileOption(
              icon: Icons.mobile_friendly,
              title: 'App Version',
              subtitle: 'Manage notifications and preferences',
              onTap: () {
                // Navigator.pushNamed(context, '/settings');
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
                // Navigator.pushNamed(context, '/help-center');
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
                  // Color.fromRGBO(45, 60, 99,2),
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
