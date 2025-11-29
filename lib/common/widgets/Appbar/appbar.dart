import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../utils/device/device_utility.dart';


class TAppBar extends StatelessWidget implements PreferredSizeWidget{
  // final dynamic showBackArrow;

  const TAppBar({
    super.key,
    required this.title,
    this.actions,
    this.leadingIcon,this.leadingOnPressed,
    this.showBackArrow = false,
    this.backgroundColor,
  });

  final Widget? title;
  final List<Widget>? actions;
  final VoidCallback? leadingOnPressed;
  final dynamic leadingIcon;
  final bool showBackArrow;
  final dynamic backgroundColor;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      automaticallyImplyLeading: false,
      leading: showBackArrow
          ? IconButton(onPressed: () => Get.back(), icon: Icon(Icons.arrow_left))
          : leadingIcon !=null
          ? IconButton(onPressed: leadingOnPressed , icon: Icon(leadingIcon))
          : null ,
      title: title,
      actions: actions,
      backgroundColor: Colors.red[300],
    );
  }

  @override
  // TODO: implement preferredSize
  Size get preferredSize => Size.fromHeight(TDeviceUtils.getAppBarHeight());



}
