// File: 02.LinearIndicator.dart
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('02.LinearIndicator Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: LinearProgressIndicator(
          // 🏷️ value: progress ratio
          // 🔹 Default: null indeterminate
          // 📋 All Options: [null বা 0..1 double]
          value: 0.65,
          // 🏷️ backgroundColor: track color
          // 🔹 Default: null
          // 📋 All Options: [Color বা null]
          backgroundColor: Colors.deepPurple.shade100,
          // 🏷️ color: progress color
          // 🔹 Default: null
          // 📋 All Options: [Color বা null]
          color: Colors.deepPurple,
          // 🏷️ minHeight: bar height
          // 🔹 Default: 4.0
          // 📋 All Options: [double বা null]
          minHeight: 10,
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: LinearProgressIndicator)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 LinearProgressIndicator ]

📌 LinearProgressIndicator-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - horizontal progress bar দেখানো।

2. প্যারামিটার ম্যাপিং:
   - উদাহরণে constructor-এর গুরুত্বপূর্ণ parameter-গুলো বাস্তব value দিয়ে দেখানো হয়েছে।
   - layout, style, callback এবং accessibility option-গুলো প্রয়োগসহ ব্যাখ্যা করা হয়েছে।
================================================================================
*/
