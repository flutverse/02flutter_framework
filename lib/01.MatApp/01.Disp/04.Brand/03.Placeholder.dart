// File: 03.Placeholder.dart
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('03.Placeholder Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Placeholder(
          // 🏷️ color: placeholder color
          // 🔹 Default: grey
          // 📋 All Options: [Color]
          color: Colors.deepPurple,
          // 🏷️ strokeWidth: line width
          // 🔹 Default: 2.0
          // 📋 All Options: [double]
          strokeWidth: 2,
          // 🏷️ fallbackWidth: unbounded width
          // 🔹 Default: 400.0
          // 📋 All Options: [double]
          fallbackWidth: 240,
          // 🏷️ fallbackHeight: unbounded height
          // 🔹 Default: 400.0
          // 📋 All Options: [double]
          fallbackHeight: 140,
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: Placeholder)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 Placeholder ]

📌 Placeholder-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - অসম্পূর্ণ UI-এর জন্য layout placeholder আঁকা।

2. প্যারামিটার ম্যাপিং:
   - উদাহরণে constructor-এর গুরুত্বপূর্ণ parameter-গুলো বাস্তব value দিয়ে দেখানো হয়েছে।
   - layout, style, callback এবং accessibility option-গুলো প্রয়োগসহ ব্যাখ্যা করা হয়েছে।
================================================================================
*/
