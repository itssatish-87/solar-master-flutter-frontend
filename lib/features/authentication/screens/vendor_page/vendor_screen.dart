import 'package:flutter/material.dart';
import 'package:urjaconnect/features/authentication/screens/vendor_page/widget/city_selector.dart';
import 'package:urjaconnect/features/authentication/screens/vendor_page/widget/vendor_information.dart';
import 'package:urjaconnect/features/authentication/screens/vendor_page/widget/vendor_list_by_city.dart';

import '../../../../common/widgets/Appbar/custom_appbar.dart';

class VendorScreen extends StatefulWidget {
  const VendorScreen({super.key});

  @override
  State<VendorScreen> createState() => _VendorScreenState();
}

class _VendorScreenState extends State<VendorScreen> {
  String? selectedCity;





  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: const Color(0xFFEFF7F7),
        appBar: UcAppBar(
          title: "Local Verified Vendor",
          menuItems: [
            PopupMenuItem(
              child: const Text("Profile"),
              onTap: () => debugPrint("Profile clicked"),
            ),
            PopupMenuItem(
              child: const Text("Settings"),
              onTap: () => debugPrint("Settings clicked"),
            ),
            PopupMenuItem(
              child: const Text("Logout"),
              onTap: () => debugPrint("Logout clicked"),
            ),
          ],
        ),
        body: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: 10),

              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 24.0),
                child: Text(
                  "Find trusted solar installation vendors near you.",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 15,
                    height: 1.4,
                    color: Color(0xFF005B4F),
                  ),
                ),
              ),

              const SizedBox(height: 16),

              /// 🔹 City selector widget (reusable)
              CitySelector(
                cities: cities,
                selectedCity: selectedCity,
                onChanged: (value) {
                  setState(() {
                    selectedCity = value;
                  });
                },
              ),

              const SizedBox(height: 16),

              /// 🔹 Vendor list widget (reusable)
              VendorListByCity(
                vendors: vendors,
                selectedCity: selectedCity,
              ),
            ],
          ),
        ),
      ),
    );
  }
}


