import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:urjaconnect/features/authentication/screens/home/home.dart';
import 'package:urjaconnect/features/authentication/screens/profile/user_profile.dart';
import '../../vendor_page/vendor_screen.dart';

class NavigationControllers extends GetxController {
  RxInt selectedIndex = 0.obs;

  final screens = [
    const HomeScreen(),
    const VendorScreen(),
    const Center(child: Text("Track Screen")),
    const UserProfileScreen(), // temporary screen

  ];
}
