import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:urjaconnect/features/authentication/screens/login/user/userlogin.dart';
import 'package:urjaconnect/utils/constants/size_config.dart';

import '../../../../../common/widgets/signupelement/signup_element.dart';

class UserSignupScreen extends StatelessWidget {
  const UserSignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);
    final height = MediaQuery.of(context).size.height;

    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
        // ensure scaffold will resize when keyboard opens
        resizeToAvoidBottomInset: true,
        body: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          // add padding for status/top and also for keyboard bottom inset
          padding: EdgeInsets.only(
            left: 16,
            right: 16,
            top: SizeConfig.h(3),
            bottom: MediaQuery.of(context).viewInsets.bottom + 16,
          ),
          child: ConstrainedBox(
            // make Column at least as tall as the viewport so it lays out nicely
            constraints: BoxConstraints(
                minHeight: height - MediaQuery.of(context).padding.top),
            child: IntrinsicHeight(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(height: SizeConfig.h(4)),
                  Text(
                    "Create your Account",
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: SizeConfig.font(6),
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: SizeConfig.h(1)),
                  Text(
                    "Fill your information below or \n create your account to login",
                    style: TextStyle(
                      color: Colors.grey[700],
                      fontSize: SizeConfig.font(3.5),
                    ),
                  ),

                  SizedBox(height: SizeConfig.h(4)),

                  // main form area
                  Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        SignUpElement(
                          labelText: "User Name",
                          hintText: "eg.Rajat",
                          keyboardType: TextInputType.text,
                          prefixIcon: Icons.person,
                        ),
                        SizedBox(
                          height: SizeConfig.h(2),
                        ),
                        SignUpElement(
                          labelText: "Email",
                          hintText: "enter your email ",
                          keyboardType: TextInputType.emailAddress,
                          prefixIcon: Icons.email,
                        ),
                        SizedBox(
                          height: SizeConfig.h(2),
                        ),
                        SignUpElement(
                          labelText: "Password",
                          hintText: "enter your password ",
                          keyboardType: TextInputType.text,
                          prefixIcon: Icons.lock,
                        ),
                        SizedBox(
                          height: SizeConfig.h(2),
                        ),
                        SignUpElement(
                          labelText: "Confirm Password",
                          hintText: "enter your confirm password ",
                          keyboardType: TextInputType.text,
                          prefixIcon: Icons.lock,
                        ),
                        // SizedBox(
                        //   height: SizeConfig.h(2),
                        // ),
                        // // SignUpElement(
                        // //   labelText: "Company Name",
                        // //   hintText: "company name",
                        // //   keyboardType: TextInputType.text,
                        // //   prefixIcon: Icons.school,
                        // // ),
                        SizedBox(
                          height: SizeConfig.h(2),
                        ),
                        SignUpElement(
                          labelText: "Phone Number",
                          hintText: "enter your phone number ",
                          keyboardType: TextInputType.phone,
                          prefixIcon: Icons.phone,
                        ),
                        SizedBox(
                          height: SizeConfig.h(2),
                        ),
                        SignUpElement(
                          labelText: "City",
                          hintText: "eg.,Delhi, Mumbai, Bangalore ",
                          keyboardType: TextInputType.text,
                          prefixIcon: Icons.location_city,
                        ),
                      ],
                    ),
                  ),

                  // optional spacer to push content up if you want bottom-aligned button
                  SizedBox(
                    height: SizeConfig.h(4),
                  ),
                  // Example submit button pinned near bottom of screen
                  SizedBox(
                    width: SizeConfig.w(80),
                    height: SizeConfig.h(5),
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(10), // 👈 kam radius
                        ),
                        backgroundColor: Color(0xFF00695C),
                      ),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => UserLoginScreen()),
                        );
                      },
                      child: Text(
                        "Submit",
                        style: TextStyle(fontSize: 16, color: Colors.white),
                      ),
                    ),
                  ),

                  SizedBox(height: SizeConfig.h(1)),

                  Text(
                    "OR",
                    style: TextStyle(
                      fontSize: SizeConfig.font(2),
                    ),
                  ),

                  SizedBox(height: SizeConfig.h(1)),
                  RichText(
                    text: TextSpan(
                      text: "Don't have an account? ",
                      style: TextStyle(color: Colors.black, fontSize: 14),
                      children: [
                        TextSpan(
                          text: "Login",
                          style: TextStyle(
                            color: Colors.cyan,
                            fontWeight: FontWeight.bold,
                          ),
                          recognizer: TapGestureRecognizer()
                            ..onTap = () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(builder: (_) => UserLoginScreen()),
                              );
                            },
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
