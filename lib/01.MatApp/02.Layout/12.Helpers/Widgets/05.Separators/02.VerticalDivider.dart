// File: 02.VerticalDivider.dart
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('02.VerticalDivider Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: VerticalDivider(
          // 🏷️ width: layout width
          // 🔹 Default: 16.0
          // 📋 All Options: [double বা null]
          width: 24,
          // 🏷️ thickness: line thickness
          // 🔹 Default: 1.0
          // 📋 All Options: [double বা null]
          thickness: 2,
          // 🏷️ indent: উপরের inset
          // 🔹 Default: 0.0
          // 📋 All Options: [double বা null]
          indent: 8,
          // 🏷️ endIndent: নিচের inset
          // 🔹 Default: 0.0
          // 📋 All Options: [double বা null]
          endIndent: 8,
          // 🏷️ color: line color
          // 🔹 Default: theme
          // 📋 All Options: [Color বা null]
          color: Colors.deepPurple,
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: VerticalDivider)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 VerticalDivider ]

📌 VerticalDivider-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - vertical separator আঁকা।

2. প্যারামিটার ম্যাপিং:
   - উদাহরণে constructor-এর গুরুত্বপূর্ণ parameter-গুলো বাস্তব value দিয়ে দেখানো হয়েছে।
   - layout, style, callback এবং accessibility option-গুলো প্রয়োগসহ ব্যাখ্যা করা হয়েছে।
================================================================================
*/
