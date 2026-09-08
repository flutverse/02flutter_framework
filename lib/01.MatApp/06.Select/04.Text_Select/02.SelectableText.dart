// File: 02.SelectableText.dart
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('02.SelectableText Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: SelectableText(
          'Long press করে text select করুন',
          style: const TextStyle(fontSize: 20, color: Colors.deepPurple),
          showCursor: true,
          selectionColor: Colors.amber,
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: SelectableText)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 SelectableText ]

📌 SelectableText-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - একটি নির্দিষ্ট text নির্বাচনযোগ্য করা।
2. প্যারামিটার ম্যাপিং:
   - selection state, callback, value ও accessibility parameter বাস্তব উদাহরণে দেখানো হয়েছে।
================================================================================
*/
