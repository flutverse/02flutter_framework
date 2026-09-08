// File: 04.Transform_translate.dart
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('04.Transform translate Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Transform.rotate(
          angle: 0.15,
          alignment: Alignment.center,
          origin: Offset.zero,
          transformHitTests: true,
          child: Container(
            width: 180,
            height: 100,
            color: Colors.deepPurple,
            child: const Center(
              child: Text("Transform", style: TextStyle(color: Colors.white)),
            ),
          ),
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: Transform)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 Transform ]

📌 Transform-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - matrix বা scale/translate/flip transform প্রয়োগ করা।

2. প্যারামিটার ম্যাপিং:
   - উদাহরণে বিষয়টির গুরুত্বপূর্ণ constructor বা rendering option-গুলো বাস্তব value দিয়ে দেখানো হয়েছে।
   - visual style, painting, layout এবং accessibility-এর সম্পর্ক ব্যাখ্যা করা হয়েছে।
================================================================================
*/
