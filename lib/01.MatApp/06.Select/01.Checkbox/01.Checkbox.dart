// File: 01.Checkbox.dart
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('01.Checkbox Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Checkbox(
          value: true,
          tristate: true,
          activeColor: Colors.deepPurple,
          checkColor: Colors.white,
          onChanged: (value) {},
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: Checkbox)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 Checkbox ]

📌 Checkbox-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - boolean বা tristate checkbox selection নেওয়া।
2. প্যারামিটার ম্যাপিং:
   - selection state, callback, value ও accessibility parameter বাস্তব উদাহরণে দেখানো হয়েছে।
================================================================================
*/
