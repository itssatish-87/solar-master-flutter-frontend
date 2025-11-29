import 'package:flutter/material.dart';
import 'package:urjaconnect/features/authentication/screens/home/widget/home_vertical_card.dart';
import 'package:urjaconnect/features/authentication/screens/solarcalculate/solar_calculation.dart';
import 'package:urjaconnect/features/authentication/screens/subsidy/subsidy.dart';

import '../../../../common/widgets/Appbar/custom_appbar.dart';
import '../../../../utils/constants/size_config.dart';
import '../vendor_page/vendor_screen.dart';

class HomeScreen extends StatelessWidget {
  final double size;
  final String imgPath = 'assets/images/solarpanel.png';

  const HomeScreen({super.key, this.size = 84});

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);

    return SafeArea(
      child: Scaffold(
        backgroundColor: const Color(0xFFEEEEEE),

        // ---------- APPBAR ----------
        appBar: UcAppBar(
          title: "SolarConnect",
          menuItems: [
            PopupMenuItem(
              child: const Text("About US"),
              onTap: () {
                // Handle profile
                debugPrint("AboutUs clicked");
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


        // ---------- BODY WITH SCROLL ----------
        body: ListView(
          padding: const EdgeInsets.only(top: 10),
              children: [
                // const SizedBox(height: 5),

                SizedBox(height: SizeConfig.h(5),),

                // ---------------- CARD ITEM ----------------
               Padding(
                 padding: const EdgeInsets.symmetric(horizontal: 50),
                 child: Row(
                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                   children: [
                     TCardVertical(onTap: () {
                       Navigator.push(
                         context,
                         MaterialPageRoute(builder: (_) => SolarCalculationScreen()),
                       );
                     },
                       text:"Solar calculator",
                         image: Image.asset("assets/icons/calculator.png"),
                     ),
                      TCardVertical(onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => SubsidyScreen()),
                        );
                      },

                          text:"Subsidy Info",
                          image: Image.asset("assets/icons/loan.png")),
                   ],
                 ),
               ),

                const SizedBox(height: 50),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 50),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      TCardVertical(onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => VendorScreen()),
                        );
                      },
                        text:"Find Vendors",
                        image: Image.asset("assets/icons/tracking.png"),),

                      TCardVertical(onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => SolarCalculationScreen()),
                        );
                      },

                          text:"Track Installation",
                          image: Image.asset("assets/icons/history.png")),
                    ],
                  ),
                ),



                const SizedBox(height: 5),
              ],
            ),
          ),
        );
  }
}
