// File: 03.Switch.dart
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('03.Switch Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Switch(
          value: true,
          activeThumbColor: Colors.deepPurple,
          activeTrackColor: Colors.deepPurple.shade200,
          onChanged: (value) {},
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: Switch)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 Switch ]

📌 Switch-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - on/off preference input নেওয়া।

2. প্যারামিটার ম্যাপিং:
   - constructor-এর গুরুত্বপূর্ণ input, state, validation, callback ও accessibility parameter বাস্তব value দিয়ে দেখানো হয়েছে।
================================================================================
*/
