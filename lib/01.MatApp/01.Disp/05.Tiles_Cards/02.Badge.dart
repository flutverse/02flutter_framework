// File: 02.Badge.dart
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('02.Badge Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Badge(
          // 🏷️ label: badge label
          // 🔹 Default: null
          // 📋 All Options: [Widget বা null]
          label: const Text('3'),
          // 🏷️ isLabelVisible: label visibility
          // 🔹 Default: true
          // 📋 All Options: [bool]
          isLabelVisible: true,
          // 🏷️ backgroundColor: badge background
          // 🔹 Default: error color
          // 📋 All Options: [Color বা null]
          backgroundColor: Colors.red,
          // 🏷️ textColor: label color
          // 🔹 Default: onError
          // 📋 All Options: [Color বা null]
          textColor: Colors.white,
          // 🏷️ child: মূল content
          // 🔹 Default: null
          // 📋 All Options: [Widget বা null]
          child: const Icon(Icons.notifications, size: 48),
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: Badge)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 Badge ]

📌 Badge-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - notification count badge overlay করা।

2. প্যারামিটার ম্যাপিং:
   - উদাহরণে constructor-এর গুরুত্বপূর্ণ parameter-গুলো বাস্তব value দিয়ে দেখানো হয়েছে।
   - layout, style, callback এবং accessibility option-গুলো প্রয়োগসহ ব্যাখ্যা করা হয়েছে।
================================================================================
*/
