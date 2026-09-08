// File: 03.SelectableText.dart
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('03.SelectableText Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: SelectableText(
          // 🏷️ data: নির্বাচনযোগ্য লেখা
          // 🔹 Default: required
          // 📋 All Options: [String]
          'Long press করে এই লেখা নির্বাচন করুন',
          // 🏷️ style: typography
          // 🔹 Default: null
          // 📋 All Options: [TextStyle বা null]
          style: const TextStyle(fontSize: 20, color: Colors.deepPurple),
          // 🏷️ textAlign: alignment
          // 🔹 Default: start
          // 📋 All Options: [TextAlign values]
          textAlign: TextAlign.center,
          // 🏷️ maxLines: line limit
          // 🔹 Default: null
          // 📋 All Options: [null বা int]
          maxLines: 2,
          // 🏷️ showCursor: cursor visibility
          // 🔹 Default: false
          // 📋 All Options: [true, false]
          showCursor: true,
          // 🏷️ selectionColor: highlight color
          // 🔹 Default: theme
          // 📋 All Options: [Color বা null]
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
   - ব্যবহারকারীকে text নির্বাচন ও copy করতে দেওয়া।

2. প্যারামিটার ম্যাপিং:
   - উদাহরণে constructor-এর গুরুত্বপূর্ণ parameter-গুলো বাস্তব value দিয়ে দেখানো হয়েছে।
   - layout, style, callback এবং accessibility option-গুলো প্রয়োগসহ ব্যাখ্যা করা হয়েছে।
================================================================================
*/
