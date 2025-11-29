import 'package:flutter/material.dart';
import 'package:urjaconnect/common/widgets/Appbar/custom_appbar.dart';

class VendorHome extends StatelessWidget {
  const VendorHome({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(child:Scaffold(
      backgroundColor: const Color(0xFFEEEEEE),

      // ---------- APPBAR ----------
      appBar: UcAppBar(
        title: "UrjaConnect",
        menuItems: [
          PopupMenuItem(
            child: const Text("Profile"),
            onTap: () {
              // Handle profile
              debugPrint("Profile clicked");
            },
          ),
          PopupMenuItem(
            child: const Text("Settings"),
            onTap: () {
              debugPrint("Settings clicked");
            },
          ),
          PopupMenuItem(
            child: const Text("Logout"),
            onTap: () {
              debugPrint("Logout clicked");
            },
          ),
        ],
      ),
    ));
  }
}
