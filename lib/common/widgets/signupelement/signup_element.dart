import 'package:flutter/material.dart';
import 'package:urjaconnect/utils/constants/size_config.dart';

class SignUpElement extends StatelessWidget {
  final String hintText;
  final TextInputType? keyboardType;
  final String labelText;
  final IconData? prefixIcon; // optional icon

  const SignUpElement({
    super.key,
    required this.hintText,
    this.keyboardType,
    required this.labelText,
    this.prefixIcon, // pass icon if you want
  });

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 5),

        SizedBox(
          width: SizeConfig.w(80),
          child: TextField(
            keyboardType: keyboardType,
            decoration: InputDecoration(
              labelText: labelText,
              labelStyle: TextStyle(color: Colors.black),
              filled: true,
              fillColor: Color(0xffF8F9FA),
              hintText: hintText,
              hintStyle: TextStyle(color: Colors.grey),
              isDense: false,
              contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),

              // optional prefix icon (only added if provided)
              prefixIcon: prefixIcon != null ? Icon(prefixIcon, size: 20) : null,

              // Rounded border
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: const BorderSide(
                  color: Colors.grey,
                  width: 1,
                ),
              ),

              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: const BorderSide(
                  color: Colors.grey,
                  width: 1,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
