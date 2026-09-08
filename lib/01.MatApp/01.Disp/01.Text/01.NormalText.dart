// File: 01.NormalText.dart
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('01.NormalText Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Text(
          // 🏷️ data: মূল লেখা
          // 🔹 Default: required
          // 📋 All Options: [String]
          'হ্যালো Flutter!',
          // 🏷️ style: লেখার style
          // 🔹 Default: ambient
          // 📋 All Options: [TextStyle বা null]
          style: const TextStyle(fontSize: 24, color: Colors.deepPurple),
          // 🏷️ textAlign: alignment
          // 🔹 Default: start
          // 📋 All Options: [TextAlign values]
          textAlign: TextAlign.center,
          // 🏷️ maxLines: line limit
          // 🔹 Default: null
          // 📋 All Options: [null বা positive int]
          maxLines: 2,
          // 🏷️ overflow: overflow আচরণ
          // 🔹 Default: clip
          // 📋 All Options: [clip, fade, ellipsis, visible]
          overflow: TextOverflow.ellipsis,
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: Text)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 Text ]

📌 Text-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - সাধারণ styled text দেখানো।

2. প্যারামিটার ম্যাপিং:
   - উদাহরণে constructor-এর গুরুত্বপূর্ণ parameter-গুলো বাস্তব value দিয়ে দেখানো হয়েছে।
   - layout, style, callback এবং accessibility option-গুলো প্রয়োগসহ ব্যাখ্যা করা হয়েছে।
================================================================================
*/
