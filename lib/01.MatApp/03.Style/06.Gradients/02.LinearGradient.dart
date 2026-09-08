// File: 02.LinearGradient.dart
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('02.LinearGradient Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Container(
          width: 260,
          height: 160,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.deepPurple, Colors.orange],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: const Center(
            child: Text(
              "Gradient",
              style: TextStyle(color: Colors.white, fontSize: 24),
            ),
          ),
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: Container)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 Container ]

📌 Container-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - Linear, radial ও sweep gradient দিয়ে smooth color transition তৈরি করা।

2. প্যারামিটার ম্যাপিং:
   - উদাহরণে বিষয়টির গুরুত্বপূর্ণ constructor বা rendering option-গুলো বাস্তব value দিয়ে দেখানো হয়েছে।
   - visual style, painting, layout এবং accessibility-এর সম্পর্ক ব্যাখ্যা করা হয়েছে।
================================================================================
*/
