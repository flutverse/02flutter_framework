// File: 04.DefaultTextStyle.dart
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('04.DefaultTextStyle Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: DefaultTextStyle(
          // 🏷️ style: inherited style
          // 🔹 Default: ambient
          // 📋 All Options: [TextStyle]
          style: const TextStyle(fontSize: 22, color: Colors.deepPurple),
          // 🏷️ child: styled subtree
          // 🔹 Default: required
          // 📋 All Options: [Widget]
          child: const Text('Inherited style'),
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: DefaultTextStyle)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 DefaultTextStyle ]

📌 DefaultTextStyle-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - descendant text-এর inherited style নির্ধারণ করা।

2. প্যারামিটার ম্যাপিং:
   - উদাহরণে constructor-এর গুরুত্বপূর্ণ parameter-গুলো বাস্তব value দিয়ে দেখানো হয়েছে।
   - layout, style, callback এবং accessibility option-গুলো প্রয়োগসহ ব্যাখ্যা করা হয়েছে।
================================================================================
*/
