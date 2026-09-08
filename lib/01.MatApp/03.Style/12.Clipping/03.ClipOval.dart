// File: 03.ClipOval.dart
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('03.ClipOval Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: ClipOval(
          clipBehavior: Clip.antiAlias,
          child: Container(width: 180, height: 120, color: Colors.deepPurple),
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: ClipOval)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 ClipOval ]

📌 ClipOval-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - oval বা circular clipping প্রয়োগ করা।

2. প্যারামিটার ম্যাপিং:
   - উদাহরণে বিষয়টির গুরুত্বপূর্ণ constructor বা rendering option-গুলো বাস্তব value দিয়ে দেখানো হয়েছে।
   - visual style, painting, layout এবং accessibility-এর সম্পর্ক ব্যাখ্যা করা হয়েছে।
================================================================================
*/
