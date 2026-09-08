// File: 02.RichText_Span.dart
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('02.RichText Span Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: RichText(
          // 🏷️ text: span tree
          // 🔹 Default: required
          // 📋 All Options: [TextSpan]
          text: TextSpan(
            text: 'Flutter ',
            style: const TextStyle(fontSize: 24),
            children: const <InlineSpan>[
              TextSpan(
                text: 'RichText',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.deepPurple,
                ),
              ),
            ],
          ),
          // 🏷️ textAlign: alignment
          // 🔹 Default: start
          // 📋 All Options: [TextAlign values]
          textAlign: TextAlign.center,
          // 🏷️ maxLines: line limit
          // 🔹 Default: null
          // 📋 All Options: [null বা int]
          maxLines: 2,
          // 🏷️ overflow: overflow
          // 🔹 Default: clip
          // 📋 All Options: [TextOverflow values]
          overflow: TextOverflow.clip,
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: RichText)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 RichText ]

📌 RichText-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - একই লেখায় একাধিক span style দেখানো।

2. প্যারামিটার ম্যাপিং:
   - উদাহরণে constructor-এর গুরুত্বপূর্ণ parameter-গুলো বাস্তব value দিয়ে দেখানো হয়েছে।
   - layout, style, callback এবং accessibility option-গুলো প্রয়োগসহ ব্যাখ্যা করা হয়েছে।
================================================================================
*/
