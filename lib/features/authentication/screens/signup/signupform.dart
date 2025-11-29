import 'package:flutter/material.dart';

class Signupform extends StatelessWidget {
  final _formKey = GlobalKey<FormState>();

  Signupform({super.key});

  @override
  Widget build(BuildContext context) {
    return Form(
      key:_formKey,
        child: Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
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
          decoration: InputDecoration(
            labelText: "Password",floatingLabelStyle:TextStyle(
            fontSize: 20,color: Colors.grey,
          ), // This appears at the top when focused
            hintText: "Password",   // This appears inside the box initially
            hintStyle: TextStyle(fontSize: 16, color: Colors.grey),
            filled: true,
            fillColor: Color(0xffF8F9FA),
            isDense: true,
            contentPadding: EdgeInsets.symmetric(vertical: 16),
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
        SizedBox(height: 10,),
        Align(
            alignment: Alignment.centerRight,
            child: TextButton(onPressed: () {}, child: Text("ForgetPassword"))),
        SizedBox(
          width: 100,
          child: ElevatedButton(onPressed: () {},
              child: Text("SignUp",
                style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),)),
        ),

      ],
    ));
  }
}
