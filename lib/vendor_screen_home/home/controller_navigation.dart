import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import 'package:urjaconnect/vendor_screen_home/home/vendor_home.dart';
import 'package:urjaconnect/vendor_screen_home/vendorprofile/vendor_profile.dart';

class ControllerNavigation extends GetxController {
  RxInt selectedIndex = 0.obs;

  final screens = [
    // const HomeScreen(),
    // const VendorScreen(),
    VendorHome(), // temporary screen
    const Center(child: Text("Project")),
    VendorProfileScreen(),
  ];
}
