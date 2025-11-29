import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:urjaconnect/vendor_screen_home/login/vendor_login.dart';
import '../../../../common/widgets/custom_shape/section_heading.dart';
import '../../../../common/widgets/images/circular_image.dart';
import '../../../../utils/constants/colors.dart';
import '../../../../utils/constants/size_config.dart';
import '../../../../utils/constants/sizes.dart';

class VendorProfileScreen extends StatelessWidget {
  const VendorProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);
    return SafeArea(
      child: Scaffold(
        backgroundColor: const Color(0xFFEFF7F7),
        // backgroundColor: Colors.grey,
        body: Column(
          children: [
            /// Top Section
            Padding(
              padding: const EdgeInsets.all(TSizes.defaultSpace),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Vendor Profile",
                    style: TextStyle(
                      fontSize: SizeConfig.font(6),
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  SizedBox(
                    height: TSizes.spaceBtwSections,
                  ),

                  /// App Bar

                  /// User Info
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: const TCircularImage(
                      image: "assets/images/google.png",
                      width: 40,
                      height: 40,
                      padding: 0,
                    ),
                    title: Text(
                      "Rajat",
                      style: Theme.of(context)
                          .textTheme
                          .headlineMedium!
                          .apply(color: TColors.black),
                    ),
                    subtitle: Text(
                      "support@solarmaster.com",
                      style: Theme.of(context)
                          .textTheme
                          .labelLarge!
                          .apply(color: TColors.black),
                    ),
                    trailing: IconButton(
                      onPressed: () {},
                      icon: const Icon(Iconsax.edit, color: TColors.black,
                        size: 30,),
                    ),
                  ),

                  const SizedBox(height: TSizes.spaceBtwSections),
                ],
              ),
            ),

            /// Account Settings
            Expanded(
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(20),
                      topRight: Radius.circular(20),
                    )
                ),
                child: Padding(
                  padding: const EdgeInsets.all(TSizes.defaultSpace),
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        TSectionHeading(title: "Account Settings",),
                        const SizedBox(height: TSizes.spaceBtwItems),
                        _buildMenuTile(
                          context,
                          Iconsax.home,
                          "My Addresses",
                          "Set shopping delivery address",
                              () {},
                        ),
                        _buildMenuTile(
                          context,
                          Iconsax.bag_24,
                          "My Orders",
                          "In-progress and Completed Orders",
                              () {},
                        ),
                        _buildMenuTile(
                          context,
                          Iconsax.notification,
                          "Notifications",
                          "Set any kind of notification message",
                              () {},
                        ),
                        _buildMenuTile(
                          context,
                          Iconsax.setting,
                          "Setting",
                          "change made by setting",
                              () {},
                        ),
                        _buildMenuTile(
                          context,
                          Iconsax.logout,
                          "Log Out",
                          " tap this button for logout",
                              () {
                            _showLogoutDialog(context);
                          },
                        ),

                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Custom Menu Tile
  Widget _buildMenuTile(BuildContext context, IconData icon, String title,
      String subtitle, VoidCallback onTap) {
    return ListTile(
      leading: Icon(
        icon,
        color: TColors.primary,
        size: 36,
      ),
      title: Text(
        title,
        style: Theme.of(context).textTheme.titleMedium,
      ),
      subtitle: Text(subtitle,
          style: Theme.of(context).textTheme.bodyMedium,
          maxLines: 1,
          overflow: TextOverflow.ellipsis),
      onTap: onTap,
    );
  }
}

Future<void> _showLogoutDialog(BuildContext context) async {
  final confirm = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      title: const Text("Logout"),
      content: const Text("Are you sure you want to logout?"),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, false),
          child: const Text("Cancel"),
        ),
        TextButton(
          onPressed: () => Navigator.pop(context, true),
          child: const Text("Confirm"),
        ),
      ],
    ),
  );

  if (confirm == true) {
    if (!context.mounted) return;
    _logoutUser(context);
  }
}

Future<void> _logoutUser(BuildContext context) async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.clear();

  if (!context.mounted) return;

  Navigator.pushAndRemoveUntil(
    context,
    MaterialPageRoute(builder: (_) => VendorLoginScreen()),
        (route) => false,
  );
}
