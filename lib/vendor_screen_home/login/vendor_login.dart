import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:urjaconnect/features/authentication/screens/login/user/userlogin.dart';
import 'package:urjaconnect/vendor_screen_home/signup/vendor_signup.dart';
import '../../utils/constants/size_config.dart';
import '../home/navigation_vendor.dart';
import '../../features/authentication/screens/login/loginform.dart';

class VendorLoginScreen extends StatelessWidget {
  const VendorLoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Initialize responsive sizes
    SizeConfig.init(context);

    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,

        // Scrollable screen for small devices
        body: SingleChildScrollView(
          child: Center(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                SizedBox(height: SizeConfig.h(8)),

                // Logo and text area
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                        child:Column(
                          children: [
                            Image.asset(
                              "assets/images/solarpanel.png",
                              height: SizeConfig.h(12),
                              width: SizeConfig.w(28),
                              fit: BoxFit.contain,
                            ),
                            SizedBox(height: SizeConfig.h(4)),

                            // Main welcome text
                            Text(
                              "Welcome to Urjaconnect",
                              style: TextStyle(
                                fontSize: SizeConfig.font(6),
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                              ),
                            ),

                            // Subtitle text
                            Text(
                              "Fast, Reliable, and Efficient Shipping",
                              style: TextStyle(
                                fontSize: SizeConfig.font(3),
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        )
                      // App logo

                    ),
                  ],
                ),

                SizedBox(height: SizeConfig.h(4)),

                // Login form widget
                LoginForm(loginType: LoginType.vendor,
                  onSubmit: (String emailOrMobile, String password) async {
                    await Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (_) => VendorNavigation()),
                    );
                  },
                ),

                SizedBox(height: SizeConfig.h(1)),

                // OR, Google Sign in and Signup
                Center(
                  child: Column(
                    children: [
                      // OR text
                      Text(
                        "OR",
                        style: TextStyle(
                          fontSize: SizeConfig.font(3),
                        ),
                      ),

                      SizedBox(height: SizeConfig.h(1)),

                      // Google sign-in button
                      SizedBox(
                        width: SizeConfig.w(80),
                        height: SizeConfig.h(5),
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10), // 👈 kam radius
                            ),
                            backgroundColor: Color(0xFF00695C),
                          ),
                          onPressed: (){
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => UserLoginScreen()),
                            );
                          },
                          child: Text(
                            "user login here",
                            style: TextStyle(fontSize: 16, color: Colors.white),
                          ),
                        ),
                      ),

                      SizedBox(height: SizeConfig.h(2)),

                      //
                      RichText(
                        text: TextSpan(
                          text: "Don't have an account? ",
                          style: TextStyle(color: Colors.black, fontSize: 14),
                          children: [
                            TextSpan(
                              text: "SignUp",
                              style: TextStyle(
                                color: Colors.cyan,
                                fontWeight: FontWeight.bold,
                              ),
                              recognizer: TapGestureRecognizer()
                                ..onTap = () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(builder: (_) => VendorSignupScreen()),
                                  );
                                },
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                ),

                SizedBox(height: SizeConfig.h(3)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
