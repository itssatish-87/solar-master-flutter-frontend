import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:urjaconnect/vendor_screen_home/login/vendor_login.dart';
import 'package:urjaconnect/features/authentication/screens/signup/usersignup/user_signup.dart';

import '../../../../../utils/constants/size_config.dart';

import '../../home/control/navigator_menu.dart';
import '../loginform.dart';

class UserLoginScreen extends StatelessWidget {
  const UserLoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);
    return SafeArea(
        child:Scaffold(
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
                  LoginForm(
                    loginType: LoginType.vendor,
                    onSubmit: (String emailOrMobile, String password) async {
                      // Save login state
                      final prefs = await SharedPreferences.getInstance();
                      await prefs.setBool("isLoggedIn", true);

                      // ✅ After async work, check widget still mounted
                      if (!context.mounted) return;

                      // Navigate safely
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(builder: (_) => const NavigationMenu()),
                            (route) => false,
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
                            fontSize: SizeConfig.font(2),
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
                                MaterialPageRoute(builder: (context) => VendorLoginScreen()),
                              );
                            },
                            child: Text(
                              "vendor login here",
                              style: TextStyle(fontSize: 16, color: Colors.white),
                            ),
                          ),
                        ),

                        SizedBox(height: SizeConfig.h(2)),

                        // Signup navigation
                        // Row(
                        //   mainAxisAlignment: MainAxisAlignment.center,
                        //   children: [
                        //     Text("Don't have an account?",style: TextStyle(fontSize: 12),),
                        //     TextButton(onPressed: ()=> UserSignupScreen(),iconAlignment: IconAlignment.start, child: Text("SignUp",
                        //     style: TextStyle(fontSize: 14,color: Colors.blue,fontWeight: FontWeight.bold),
                        //
                        //     ))
                        //   ],
                        // )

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
                                      MaterialPageRoute(builder: (_) => UserSignupScreen()),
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
