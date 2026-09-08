// File: 02.Switch.dart
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('02.Switch Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Switch(
          value: true,
          onChanged: (value) {},
          activeThumbColor: Colors.deepPurple,
          activeTrackColor: Colors.deepPurple.shade200,
          thumbIcon: const WidgetStatePropertyAll(Icon(Icons.check)),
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
   - selection state, callback, value ও accessibility parameter বাস্তব উদাহরণে দেখানো হয়েছে।
================================================================================
*/
