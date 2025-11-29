import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    // Run after first frame so context is fully ready
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _checkLogin(context);
    });
  }

  Future<void> _checkLogin(BuildContext context) async {
    await Future.delayed(const Duration(seconds: 3));
    final prefs = await SharedPreferences.getInstance();
    final isLoggedIn = prefs.getBool("isLoggedIn") ?? false;

    // Guard context after async gap
    if (!context.mounted) return;

    if (isLoggedIn) {
      Navigator.pushReplacementNamed(context, '/userHome');
    } else {
      Navigator.pushReplacementNamed(context, '/login');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child:Image.asset(
        "assets/images/solarpanel.png",
        height: 150,
      ),),
    );
  }
}
