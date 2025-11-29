import 'package:flutter/material.dart';
import 'package:urjaconnect/features/authentication/screens/home/control/navigator_menu.dart';

class OTPScreen extends StatefulWidget {
  final String mobile;

  const OTPScreen({super.key, required this.mobile});

  @override
  State<OTPScreen> createState() => _OTPScreenState();
}

class _OTPScreenState extends State<OTPScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _otpCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Verify OTP")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [

              Text(
                "OTP sent to ${widget.mobile}",
                style: TextStyle(fontSize: 18),
              ),

              SizedBox(height: 20),

              // OTP INPUT BOX
              TextFormField(
                controller: _otpCtrl,
                keyboardType: TextInputType.number,
                maxLength: 6,
                textAlign: TextAlign.center,
                decoration: InputDecoration(
                  labelText: "Enter OTP",
                  hintText: "6-digit OTP",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Please enter OTP";
                  }
                  if (value.length != 6) {
                    return "OTP must be 6 digits";
                  }
                  return null;
                },
              ),

              SizedBox(height: 20),

              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    // TODO: verify OTP with backend here
                    // On success, navigate to home (bottom navigation)
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (_) => const NavigationMenu()),
                    );
                  }
                },
                child: const Text("Verify OTP"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
