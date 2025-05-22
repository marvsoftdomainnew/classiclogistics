import 'package:classic_logistics/widget/text.dart';
import 'package:flutter/material.dart';
import 'package:classic_logistics/widget/text.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final Icon leading;
  // final Color colors;
  final List<Widget>? actions;


  const CustomAppBar({
    required this.title,
    this.actions,
    required this.leading,
    // required this.colors
});

  @override
  Widget build(BuildContext){
    return AppBar(
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
              bottomRight: Radius.circular(30),
              bottomLeft:Radius.circular(30)
          )
      ),
      centerTitle: true,
      iconTheme: IconThemeData(
        color: Colors.white
      ),
      title: Text(title,style:mTextStylewhite24()),
      actions: actions,
      leading: leading,
      backgroundColor: Color.fromRGBO(45, 60, 99,2),
      elevation: 4.0,
    );
  }
    @override
    Size get preferredSize => Size.fromHeight(kToolbarHeight); // Default app bar height

}