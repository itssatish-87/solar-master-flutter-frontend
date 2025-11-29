import 'package:flutter/material.dart';
import 'package:urjaconnect/features/authentication/screens/home/control/navigator_menu.dart';
import 'package:urjaconnect/features/authentication/screens/login/user_vendor.dart';
import 'features/authentication/screens/splashscreen/splash.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      //  splash screen runs first
      initialRoute: '/splash',

      routes: {
        '/splash': (context) => const SplashScreen(),
        '/login': (context) => const UserVendorScreen(),
        '/userHome': (context) => const NavigationMenu(),
      },
    );
  }
}
