// File: 01.Icon.dart
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('01.Icon Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Icon(
          // 🏷️ icon: IconData
          // 🔹 Default: required
          // 📋 All Options: [IconData]
          Icons.flutter_dash,
          // 🏷️ size: icon size
          // 🔹 Default: 24.0
          // 📋 All Options: [double বা null]
          size: 80,
          // 🏷️ color: icon color
          // 🔹 Default: theme
          // 📋 All Options: [Color বা null]
          color: Colors.deepPurple,
          // 🏷️ semanticLabel: accessibility label
          // 🔹 Default: null
          // 📋 All Options: [String বা null]
          semanticLabel: 'Flutter icon',
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: Icon)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 Icon ]

📌 Icon-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - Material icon glyph আঁকা।

2. প্যারামিটার ম্যাপিং:
   - উদাহরণে constructor-এর গুরুত্বপূর্ণ parameter-গুলো বাস্তব value দিয়ে দেখানো হয়েছে।
   - layout, style, callback এবং accessibility option-গুলো প্রয়োগসহ ব্যাখ্যা করা হয়েছে।
================================================================================
*/
