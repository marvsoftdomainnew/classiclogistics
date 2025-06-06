import 'package:classic_logistics/constants/app_colors.dart';
import 'package:classic_logistics/widget/text.dart';
import 'package:flutter/material.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final VoidCallback? onLogout; // New field for logout button callback

  const CustomAppBar({
    required this.title,
    this.onLogout, // Accept logout callback
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          bottomRight: Radius.circular(30),
          bottomLeft: Radius.circular(30),
        ),
      ),
      centerTitle: true,
      iconTheme: IconThemeData(color: Colors.white),
      title: Text(title, style: mTextStylewhite20()),
      backgroundColor: AppColors.appbarcolor,
      elevation: 4.0,
      actions: [
        if (onLogout != null)
          IconButton(
            icon: Icon(Icons.logout, color: Colors.white),
            tooltip: 'Logout',
            onPressed: onLogout,
          ),
      ],
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight * 1.3);
}
