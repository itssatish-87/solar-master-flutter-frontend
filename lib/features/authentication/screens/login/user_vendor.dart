import 'package:flutter/material.dart';
import 'package:urjaconnect/features/authentication/screens/login/user/userlogin.dart';
import 'package:urjaconnect/vendor_screen_home/login/vendor_login.dart';

import '../../../../utils/constants/size_config.dart';


class UserVendorScreen extends StatelessWidget {
  const UserVendorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);
    return SafeArea(
      child: Scaffold(
        backgroundColor: const Color(0xFFEFF7F7),
        // backgroundColor: const Color(0xFFF9F3FF),
        // backgroundColor: Colors.deepOrangeAccent[80],
        body: Center(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Padding(
                padding: EdgeInsets.only(left: SizeConfig.w(2),top: SizeConfig.w(15)),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Image.asset(
                      "assets/images/solarpanel.png",
                      height: SizeConfig.h(20),
                      width: SizeConfig.w(25),
                      fit: BoxFit.contain,
                    ),

                    SizedBox(height: SizeConfig.h(2)),
                    Text(
                      "Welcome to Solar Master",
                      style: TextStyle(
                        fontSize: SizeConfig.font(5),
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),

                    SizedBox(height: SizeConfig.h(1),),
                    // Subtitle text
                    Text(
                      "Choose you are a User or Vendor",
                      style: TextStyle(
                        fontSize: SizeConfig.font(3),
                        color: Colors.black87,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height:SizeConfig.h(3) ,),
              Card(
                color: Colors.white,
                elevation: 5,
                child: SizedBox(
                  height:SizeConfig.h(20) ,
                  width: SizeConfig.w(60),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [

                        // USER BUTTON
                        SizedBox(
                          width: SizeConfig.w(48),
                          height: 40,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Color(0xFF00695C),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(15),
                              ),
                            ),
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(builder: (context) => const UserLoginScreen()),
                              );
                            },
                            child: const Text(
                              "User",
                              style: TextStyle(fontSize:(15), fontWeight: FontWeight.bold,
                              color: Colors.white),
                            ),
                          ),
                        ),

                        const SizedBox(height:20),

                        // VENDOR BUTTON
                        SizedBox(
                          width: SizeConfig.w(48),
                          height: 40,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Color(0xFF00695C),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(15),
                              ),
                            ),
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(builder: (context) => const VendorLoginScreen()),
                              );
                            },
                            child: const Text(
                              "Vendor",
                              style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold,
                                  color: Colors.white),
                            ),
                          ),
                        ),
                      ],
                    ),
                ),
              ),

              SizedBox(height: SizeConfig.h(8),),
              Text(
                "Smarter choices for a sustainable world",
                style: TextStyle(fontSize: 16,
                    color: Colors.black54),
              ),
          ],
          ),
        ),
        ),
      );
  }
}

