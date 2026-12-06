// File: 01.Tooltip.dart
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('01.Tooltip Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Tooltip(
          // 🏷️ message: সহায়ক tooltip text
          // 🔹 Default: required
          // 📋 All Options: [String]
          message: 'More information',
          // 🏷️ waitDuration: দেখানোর delay
          // 🔹 Default: zero
          // 📋 All Options: [Duration]
          waitDuration: const Duration(milliseconds: 300),
          // 🏷️ child: tooltip target
          // 🔹 Default: required
          // 📋 All Options: [Widget]
          child: const Icon(Icons.info, size: 48),
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: Tooltip)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 Tooltip ]

📌 Tooltip-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - contextual help দেখানো।

2. প্যারামিটার ম্যাপিং:
   - উদাহরণে constructor-এর গুরুত্বপূর্ণ parameter-গুলো বাস্তব value দিয়ে দেখানো হয়েছে।
   - layout, style, callback এবং accessibility option-গুলো প্রয়োগসহ ব্যাখ্যা করা হয়েছে।
================================================================================
*/
