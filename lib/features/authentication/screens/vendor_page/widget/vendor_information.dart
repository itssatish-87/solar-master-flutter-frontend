// Dummy vendor_screen_home data (you can replace with API later)
import 'package:flutter/cupertino.dart';

final List<Map<String, dynamic>> vendors = [
  {
    "name": "SunPower Solutions",
    "city": "Noida",
    "state": "Uttar Pradesh",
    "rating": 4.8,
    "reviews": 124,
    "features": [
      "10+ years experience",
      "Free consultation",
      "Warranty included"
    ],
    "image": AssetImage("assets/images/solarpanel.png"),
  },
  {
    "name": "SolarMax Energy",
    "city": "Lucknow",
    "state": "Uttar Pradesh",
    "rating": 4.6,
    "reviews": 89,
    "features": [
      "Government approved",
      "Fast installation",
      "24/7 Support"
    ],
    "image": AssetImage("assets/images/solarpanel.png"),
  },
  {
    "name": "GreenTech Solar",
    "city": "Noida",
    "state": "Uttar Pradesh",
    "rating": 4.7,
    "reviews": 102,
    "features": [
      "Budget friendly",
      "Premium materials",
      "Free site survey"
    ],
    "image": AssetImage("assets/images/solarpanel.png"),
  },
];




//vendor_screen_home by cities
final List<String> cities = const [
  "Noida",
  "Lucknow",
  "Kanpur",
  "Ghaziabad",
  "Varanasi",
  "Agra",
];