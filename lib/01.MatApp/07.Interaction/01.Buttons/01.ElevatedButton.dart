// File: 01.ElevatedButton.dart
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('01.ElevatedButton Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: ElevatedButton(
          onPressed: () {},
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.deepPurple,
            foregroundColor: Colors.white,
          ),
          child: const Text('Elevated'),
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: ElevatedButton)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 ElevatedButton ]

📌 ElevatedButton-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - elevated action button তৈরি করা।
2. প্যারামিটার ম্যাপিং:
   - event, callback, focus, gesture, action এবং accessibility parameter বাস্তব value দিয়ে দেখানো হয়েছে।
================================================================================
*/
