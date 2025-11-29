import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:urjaconnect/features/authentication/screens/home/control/navigation_controller.dart';


class NavigationMenu extends StatelessWidget {
  const NavigationMenu({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(NavigationControllers());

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
                  label: 'home',
                ),
                NavigationDestination(
                  icon: Image.asset("assets/icons/vendor.png", scale: 21),
                  label: 'Vendors',
                ),
                NavigationDestination(
                  icon: Image.asset("assets/icons/history.png", scale: 21),
                  label: 'Track',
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
