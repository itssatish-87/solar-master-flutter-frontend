import 'package:flutter/material.dart';
import 'package:urjaconnect/utils/constants/size_config.dart';

import '../../../../vendor_screen_home/login/vendor_login.dart';


class Signup extends StatelessWidget {
  const Signup({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SingleChildScrollView(
          child: Column(
            children: [
              Center(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 25,),
                    Image(
                        height: 170,
                        width: 130,
                        fit: BoxFit.cover,
                        image: AssetImage("assets/images/solarpanel.png")),
                    SizedBox(height: 15,),
                    Text("Welcome to GoCart",
                      style: TextStyle(fontSize: 25,
                          fontWeight: FontWeight.bold,color: Colors.black),),
                    Text("Fast, Reliable, and Efficient Shipping",
                      style: TextStyle(fontSize: 15,
                          fontWeight: FontWeight.bold,color: Colors.grey),),
                  ],
                ),
              ),
              SizedBox(height: 25,),
              Form(child:
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12,vertical: 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    TextFormField(
                      keyboardType: TextInputType.name,
                      decoration: InputDecoration(
                        labelText: "Full Name",floatingLabelStyle:TextStyle(
                        fontSize: 20,color: Colors.grey,
                      ), // This appears at the top when focused
                        hintText: "Full Name",   // This appears inside the box initially
                        hintStyle: TextStyle(fontSize: 16, color: Colors.grey),
                        filled: true,
                        fillColor: Color(0xffF8F9FA),
                        isDense: true,
                        contentPadding: EdgeInsets.symmetric(vertical: 16),
                        prefixIcon: Container(
                          margin: EdgeInsets.only(left: 12, right: 8),
                          child: Icon(Icons.person_outline_outlined, color: Colors.grey, size: 24),
                        ),
                        prefixIconConstraints: BoxConstraints(
                          minWidth: 48,
                          minHeight: 70,
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide(color: Color(0xffE4E7EB)),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide(color: Colors.deepPurple),
                        ),
                      ),
                      style: TextStyle(fontSize: 16),
                    ),
                    SizedBox(height: 15,),
                    TextFormField(
                      decoration: InputDecoration(
                        labelText: "E-mail",floatingLabelStyle:TextStyle(
                        fontSize: 20,color: Colors.grey,
                      ), // This appears at the top when focused
                        hintText: "Email",   // This appears inside the box initially
                        hintStyle: TextStyle(fontSize: 16, color: Colors.grey),
                        filled: true,
                        fillColor: Color(0xffF8F9FA),
                        isDense: true,
                        contentPadding: EdgeInsets.symmetric(vertical: 16),
                        prefixIcon: Container(
                          margin: EdgeInsets.only(left: 12, right: 8),
                          child: Icon(Icons.email, color: Colors.grey, size: 24),
                        ),
                        prefixIconConstraints: BoxConstraints(
                          minWidth: 48,
                          minHeight: 70,
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide(color: Color(0xffE4E7EB)),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide(color: Colors.deepPurple),
                        ),
                      ),
                      style: TextStyle(fontSize: 16),
                    ),
                    SizedBox(height: 15,),
                    TextFormField(
                      keyboardType: TextInputType.phone,
                      decoration: InputDecoration(
                        labelText: "Mobile No.",floatingLabelStyle:TextStyle(
                        fontSize: 20,color: Colors.grey,
                      ), // This appears at the top when focused
                        hintText: "Mobile No.",   // This appears inside the box initially
                        hintStyle: TextStyle(fontSize: 16, color: Colors.grey),
                        filled: true,
                        fillColor: Color(0xffF8F9FA),
                        isDense: true,
                        contentPadding: EdgeInsets.symmetric(horizontal: 12,vertical: 8),
                        // +91 text next to the icon
                        prefixIcon: Container(
                          margin: EdgeInsets.only(left: 12, right: 8),
                          child: Icon(Icons.phone, color: Colors.grey, size: 24),
                        ),
                        prefixIconConstraints: BoxConstraints(
                          minWidth: 48,
                          minHeight: 70,
                        ),

                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide(color: Color(0xffE4E7EB)),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide(color: Colors.deepPurple),
                        ),
                      ),
                      style: TextStyle(fontSize: 16),
                    ),
                    SizedBox(height: 15,),
                    TextFormField(
                      decoration: InputDecoration(
                        labelText: "Password",
                        floatingLabelStyle: TextStyle(fontSize: 20, color: Colors.grey),
                        hintText: "Password",
                        hintStyle: TextStyle(fontSize: 16, color: Colors.grey),
                        filled: true,
                        fillColor: Color(0xffF8F9FA),
                        isDense: true,
                        contentPadding: EdgeInsets.symmetric(horizontal: 12,vertical: 8),
                        // 📞 Icon
                        prefixIcon: Container(
                          margin: EdgeInsets.only(left: 12, right: 8),
                          child: Icon(Icons.lock_open, color: Colors.grey, size: 24),
                        ),
                        suffixIcon: Container(
                          margin: EdgeInsets.only(left: 12, right: 8),
                          child: Icon(Icons.visibility_off_outlined, color: Colors.grey, size: 24),
                        ),
                        prefixIconConstraints: BoxConstraints(
                          minWidth: 48,
                          minHeight: 70,
                        ),


                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide(color: Color(0xffE4E7EB)),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide(color: Colors.deepPurple),
                        ),
                      ),
                      style: TextStyle(fontSize: 16),
                    ),

                    SizedBox(height: 25,),
                    SizedBox(
                      width: 100,
                      child: ElevatedButton(onPressed: () {Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => VendorLoginScreen()),
                      );},
                          child: Text("SignUp",
                            style: TextStyle(fontSize: 10,fontWeight: FontWeight.bold),)),
                    ),

                  ],
                ),
              )),
              SizedBox(height: SizeConfig.h(1),),
              Column(
                  children: [
                    Text("OR",style: TextStyle(fontSize: 10),),

                    SizedBox(height: 1,),

                    TextButton(onPressed: () {Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => VendorLoginScreen()),
                    );},
                      child: Text.rich(
                          TextSpan(
                              text: " Already have an account?",
                              style:TextStyle(fontSize: 13,color: Colors.black) ,
                              children: [
                                TextSpan(
                                    text: "Login",
                                    style: TextStyle(
                                      color: Colors.blue,
                                    )
                                )]
                          )),
                    )
                  ]
              )
            ],
          ),
        ),
      ),
    );
  }
}
