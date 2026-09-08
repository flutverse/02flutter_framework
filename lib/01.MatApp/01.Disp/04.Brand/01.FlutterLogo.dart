// File: 01.FlutterLogo.dart
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('01.FlutterLogo Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: FlutterLogo(
          // 🏷️ size: logo size
          // 🔹 Default: 24.0
          // 📋 All Options: [double বা null]
          size: 120,
          // 🏷️ style: logo arrangement
          // 🔹 Default: markOnly
          // 📋 All Options: [markOnly, horizontal, stacked]
          style: FlutterLogoStyle.horizontal,
          // 🏷️ textColor: logo text color
          // 🔹 Default: blue
          // 📋 All Options: [Color]
          textColor: Colors.deepPurple,
          // 🏷️ duration: style animation duration
          // 🔹 Default: zero
          // 📋 All Options: [Duration]
          duration: const Duration(milliseconds: 400),
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: FlutterLogo)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 FlutterLogo ]

📌 FlutterLogo-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - Flutter brand logo-এর arrangement ও animation শেখানো।

2. প্যারামিটার ম্যাপিং:
   - উদাহরণে constructor-এর গুরুত্বপূর্ণ parameter-গুলো বাস্তব value দিয়ে দেখানো হয়েছে।
   - layout, style, callback এবং accessibility option-গুলো প্রয়োগসহ ব্যাখ্যা করা হয়েছে।
================================================================================
*/
