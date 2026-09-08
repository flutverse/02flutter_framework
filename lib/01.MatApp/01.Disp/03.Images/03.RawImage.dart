// File: 03.RawImage.dart
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('03.RawImage Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: RawImage(
          // 🏷️ image: dart:ui Image
          // 🔹 Default: null
          // 📋 All Options: [ui.Image বা null]
          image: null,
          // 🏷️ width: প্রস্থ
          // 🔹 Default: null
          // 📋 All Options: [double বা null]
          width: 200,
          // 🏷️ height: উচ্চতা
          // 🔹 Default: null
          // 📋 All Options: [double বা null]
          height: 120,
          // 🏷️ scale: pixel scale
          // 🔹 Default: 1.0
          // 📋 All Options: [double]
          scale: 1.0,
          // 🏷️ filterQuality: sampling quality
          // 🔹 Default: medium
          // 📋 All Options: [FilterQuality values]
          filterQuality: FilterQuality.medium,
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: RawImage)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 RawImage ]

📌 RawImage-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - low-level raw image rendering-এর parameter শেখানো।

2. প্যারামিটার ম্যাপিং:
   - উদাহরণে constructor-এর গুরুত্বপূর্ণ parameter-গুলো বাস্তব value দিয়ে দেখানো হয়েছে।
   - layout, style, callback এবং accessibility option-গুলো প্রয়োগসহ ব্যাখ্যা করা হয়েছে।
================================================================================
*/
