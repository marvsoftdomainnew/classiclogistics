import 'package:classic_logistics/constants/app_colors.dart';
import 'package:classic_logistics/widget/text.dart';
import 'package:flutter/material.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  // final Widget? leading;
  // final List<Widget>? actions;

  const CustomAppBar({
    required this.title,
    // this.actions,
    // this.leading,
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
      // actions: actions,
      // leading: leading ??
      //     IconButton(
      //       icon: Icon(Icons.arrow_back),
      //       onPressed: () {
      //         Navigator.of(context).pop();
      //       },
      //     ),
      backgroundColor: AppColors.appbarcolor,
      elevation: 4.0,
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight * 1.3);
}
