import 'package:flutter/material.dart';
import '../vendor_card.dart';

/// 🔹 Reusable Vendor List Widget (filtered by city)
class VendorListByCity extends StatelessWidget {
  final List<Map<String, dynamic>> vendors;
  final String? selectedCity;

  const VendorListByCity({
    super.key,
    required this.vendors,
    required this.selectedCity,
  });

  @override
  Widget build(BuildContext context) {
    if (selectedCity == null) {
      return const Padding(
        padding: EdgeInsets.only(top: 20),
        child: Text(
          "Please select a city to view vendors.",
          style: TextStyle(
            fontSize: 14,
            color: Colors.black54,
          ),
        ),
      );
    }

    // Filter vendors by selected city
    final filtered =
    vendors.where((v) => v["city"] == selectedCity).toList();

    if (filtered.isEmpty) {
      return const Padding(
        padding: EdgeInsets.all(20),
        child: Text(
          "No vendors found in this city.",
          style: TextStyle(
            fontSize: 16,
            color: Colors.redAccent,
            fontWeight: FontWeight.w600,
          ),
        ),
      );
    }

    return GridView.count(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      crossAxisCount: 1,
      crossAxisSpacing: 12,
      mainAxisSpacing: 16,
      childAspectRatio: 1.5, // a bit more height, avoids bottom overflow
      children: filtered.map((vendor) {
        // 🔹 Safely extract values with fallbacks
        final String name =
            vendor["name"]?.toString() ?? "Unknown Vendor";
        final String city =
            vendor["city"]?.toString() ?? "Unknown City";
        final String state =
            vendor["state"]?.toString() ?? "";

        final double rating =
            (vendor["rating"] as num?)?.toDouble() ?? 0.0;
        final int reviews =
            (vendor["reviews"] as int?) ?? 0;

        // support both "feature" (String) and "features" (List<String>)
        final List<String> featuresList =
            (vendor["features"] as List?)?.map((e) => e.toString()).toList() ??
                const [];
        final String feature =
            vendor["feature"]?.toString() ??
                (featuresList.isNotEmpty ? featuresList.first : "");

        // image: either vendor_screen_home["image"] or default asset

        return VendorCard(
          name: name,
          city: city,
          state: state,
          rating: rating,
          reviews: reviews,
          feature: feature,
          onContactTap: () {},
          onBookTap: () {},
          features: featuresList,  // you have this required param in ctor
        );
      }).toList(),
    );
  }
}
