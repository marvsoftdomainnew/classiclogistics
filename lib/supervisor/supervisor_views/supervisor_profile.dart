import 'package:classic_logistics/constants/app_colors.dart';
import 'package:classic_logistics/roots/app_routes.dart';
import 'package:classic_logistics/viewmodeles/supervisor_viewmodels/supervisor_profile_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../widget/custom_app_bar.dart';

class SupervisorProfilePage extends StatefulWidget {
  @override
  _SupervisorProfilePageState createState() => _SupervisorProfilePageState();
}

class _SupervisorProfilePageState extends State<SupervisorProfilePage> {
  final SupervisorProfileController _controller = Get.put(SupervisorProfileController());

  @override
  void initState() {
    super.initState();
    _controller.fetchProfile();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: CustomAppBar(
        title: '  Profile\n(प्रोफ़ाइल)',
        onLogout: () {
          showLogoutConfirmation(context);
        },
      ),
      body: SafeArea(
        child: Obx(() {
          final profile = _controller.supervisorProfileData.value;
          if (profile == null) {
            return Center(child: CircularProgressIndicator());
          }
        
          return SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildProfileHeader(profile),
                  _buildSectionTitle("Personal Details"),
                  _buildDetailCard(
                      icon: Icons.person, label: "Name", value: profile.name),
                  _buildDetailCard(
                      icon: Icons.cake,
                      label: "Date of Birth",
                      value: profile.dob),
                  _buildDetailCard(
                      icon: Icons.male, label: "Gender", value: profile.gender),
                  SizedBox(height: 16),
                  _buildSectionTitle("Contact Details"),
                  _buildDetailCard(
                      icon: Icons.phone, label: "Mobile", value: profile.mobile),
                  _buildDetailCard(
                      icon: Icons.email, label: "Email", value: profile.email),
                  _buildDetailCard(
                      icon: Icons.verified,
                      label: "Email Verified",
                      value: profile.emailVerifiedAt ?? 'Not Verified'),
                  SizedBox(height: 16),
                  // _buildSectionTitle("License Details"),
                  // _buildDetailCard(
                  //     icon: Icons.credit_card,
                  //     label: "License Number",
                  //     value: profile.licenseNo),
                  // _buildDetailCard(
                  //     icon: Icons.event,
                  //     label: "License Expiry",
                  //     value: profile.licenseExpiryDate),
                  // SizedBox(height: 16),
                  _buildSectionTitle("Bank Details"),
                  _buildDetailCard(
                      icon: Icons.account_balance,
                      label: "Bank Name",
                      value: profile.bankName),
                  _buildDetailCard(
                      icon: Icons.numbers,
                      label: "Account Number",
                      value: profile.accountNo),
                  _buildDetailCard(
                      icon: Icons.qr_code,
                      label: "IFSC Code",
                      value: profile.ifsc),
                  SizedBox(height: 16),
                  _buildSectionTitle("Address Info"),
                  _buildDetailCard(
                      icon: Icons.location_city,
                      label: "State ID",
                      value: profile.stateId.toString()),
                  _buildDetailCard(
                      icon: Icons.apartment,
                      label: "City ID",
                      value: profile.cityId.toString()),
                  _buildDetailCard(
                      icon: Icons.pin_drop,
                      label: "Pincode",
                      value: profile.pincode),
                  _buildDetailCard(
                      icon: Icons.home,
                      label: "Full Address",
                      value: profile.address),
                  SizedBox(height: 16),
                  _buildSectionTitle("System Info"),
                  _buildDetailCard(
                      icon: Icons.verified_user,
                      label: "Status",
                      value: profile.status),
                  // _buildDetailCard(
                  //     icon: Icons.event_note,
                  //     label: "Created At",
                  //     value: profile.createdAt),
                  // _buildDetailCard(
                  //     icon: Icons.update,
                  //     label: "Updated At",
                  //     value: profile.updatedAt),
                  Padding(
                    padding: const EdgeInsets.only(top: 8.0),
                    child: _buildProfileOption(
                      icon: Icons.privacy_tip,
                      title: 'Privacy Policy',
                      onTap: () {
                        Get.toNamed(AppRoutes.privacypolicy, arguments: {
                          'url': 'https://classictrans.in/privacy-policy',
                        });
                      },
                    ),
                  ),
                ],
              ));
        }),
      ),
    );
  }

  // Widget _buildImageCard({
  //   required String label,
  //   required String? imageUrl,
  // }) {
  //   return Card(
  //     margin: EdgeInsets.symmetric(vertical: 8),
  //     shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
  //     child: Padding(
  //       padding: const EdgeInsets.all(12.0),
  //       child: Row(
  //         crossAxisAlignment: CrossAxisAlignment.start,
  //         children: [
  //           Icon(Icons.image, size: 28, color: Colors.blueAccent),
  //           SizedBox(width: 16),
  //           Expanded(
  //             child: Column(
  //               crossAxisAlignment: CrossAxisAlignment.start,
  //               children: [
  //                 Text(label,
  //                     style: TextStyle(
  //                         fontWeight: FontWeight.bold,
  //                         fontSize: 14,
  //                         color: Colors.grey[700])),
  //                 SizedBox(height: 6),
  //                 imageUrl != null && imageUrl.isNotEmpty
  //                     ? Image.network(
  //                         'https://classictrans.in/storage/$imageUrl',
  //                         height: 100)
  //                     : Text('No image uploaded',
  //                         style: TextStyle(color: Colors.grey)),
  //               ],
  //             ),
  //           ),
  //         ],
  //       ),
  //     ),
  //   );
  // }

  Widget _buildProfileHeader(profile) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        CircleAvatar(
          radius: 60,
          backgroundImage: profile.image.isNotEmpty
              ? NetworkImage('https://classictrans.in/storage/${profile.image}')
              : null,
          child: profile.image.isEmpty ? Icon(Icons.person, size: 40) : null,
        ),
      ],
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        title,
        style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Color(0xFF2D3C63)),
      ),
    );
  }

  Widget _buildDetailCard({
    required IconData icon,
    required String label,
    required String? value,
  }) {
    return Card(
      margin: EdgeInsets.symmetric(vertical: 6),
      elevation: 0.3,
      shadowColor: AppColors.black,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 14),
        child: Row(
          children: [
            CircleAvatar(
              radius: 18,
              backgroundColor: Colors.blueAccent.withOpacity(0.1),
              child: Icon(icon, color: AppColors.appbarcolor, size: 20),
            ),
            SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label,
                      style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey[600],
                          fontWeight: FontWeight.w500)),
                  SizedBox(height: 4),
                  Text(value?.isNotEmpty == true ? value! : 'N/A',
                      style:
                          TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileOption({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return ListTile(
      contentPadding: EdgeInsets.symmetric(horizontal: 12),
      leading: CircleAvatar(
        radius: 18,
        backgroundColor: Colors.blue.withOpacity(0.15),
        child: Icon(icon, color: Color(0xFF2D3C63)),
      ),
      title: Text(title, style: TextStyle(fontWeight: FontWeight.w600)),
      // trailing: Icon(Icons.arrow_forward_ios, size: 16),
      onTap: onTap,
    );
  }

  void showLogoutConfirmation(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('Logout'),
          content: Text('Are you sure you want to logout?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
                _controller.supervisorlogout();
              },
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              child: Text('Logout', style: TextStyle(color: Colors.white)),
            ),
          ],
        );
      },
    );
  }
}
