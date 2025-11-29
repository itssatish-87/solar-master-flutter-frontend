import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:urjaconnect/vendor_screen_home/home/controller_navigation.dart';



class VendorNavigation extends StatelessWidget {
  const VendorNavigation({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ControllerNavigation());

    return SafeArea(
      child: Scaffold(
        bottomNavigationBar: Obx(
              () => Container(
            decoration: const BoxDecoration(
              border: Border(
                top: BorderSide(
                  color: Colors.grey, // border color
                  width: 1,           // border thickness
                ),
              ),
            ),
            child: NavigationBar(
              height: 80,
              elevation: 0,
              selectedIndex: controller.selectedIndex.value,
              onDestinationSelected: (index) =>
              controller.selectedIndex.value = index,
              backgroundColor: Colors.white,
              indicatorColor: Colors.black12,

              destinations: [
                NavigationDestination(
                  icon: Image.asset("assets/icons/home.png", scale: 21),
                  label: 'Dashboard',
                ),
                NavigationDestination(
                  icon: Image.asset("assets/icons/history.png", scale: 21),
                  label: 'Project',
                ),
                NavigationDestination(
                  icon: Image.asset("assets/icons/user.png", scale: 21),
                  label: 'Profile',
                ),
              ],
            ),
          ),
        ),

        body: Obx(
              () => controller.screens[controller.selectedIndex.value],
        ),
      ),
    );
  }
}
