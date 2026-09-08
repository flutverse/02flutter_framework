// File: 02.IconTheme.dart
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('02.IconTheme Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: IconTheme(
          // 🏷️ data: inherited icon theme
          // 🔹 Default: required
          // 📋 All Options: [IconThemeData]
          data: const IconThemeData(size: 64, color: Colors.deepPurple),
          // 🏷️ child: themed subtree
          // 🔹 Default: required
          // 📋 All Options: [Widget]
          child: const Icon(Icons.star),
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: IconTheme)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 IconTheme ]

📌 IconTheme-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - একটি subtree-এর সব icon-এর theme নির্ধারণ।

2. প্যারামিটার ম্যাপিং:
   - উদাহরণে constructor-এর গুরুত্বপূর্ণ parameter-গুলো বাস্তব value দিয়ে দেখানো হয়েছে।
   - layout, style, callback এবং accessibility option-গুলো প্রয়োগসহ ব্যাখ্যা করা হয়েছে।
================================================================================
*/
