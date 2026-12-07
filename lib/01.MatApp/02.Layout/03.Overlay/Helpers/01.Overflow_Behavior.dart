// File: 01.Overflow_Behavior.dart
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('01.Overflow Behavior Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: SizedBox(
          width: 160,
          height: 100,
          child: OverflowBox(
            maxWidth: 260,
            maxHeight: 160,
            alignment: Alignment.center,
            child: Container(width: 240, height: 140, color: Colors.deepPurple),
          ),
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: OverflowBox)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 OverflowBox ]

📌 OverflowBox-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - parent constraint-এর বাইরে child-কে layout করার আচরণ দেখানো।

2. প্যারামিটার ম্যাপিং:
   - constructor-এর layout, sizing, direction, child এবং callback parameter-গুলো বাস্তব value দিয়ে দেখানো হয়েছে।
================================================================================
*/
