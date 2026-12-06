// File: 03.Card.dart
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('03.Card Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Card(
          // 🏷️ color: surface color
          // 🔹 Default: theme
          // 📋 All Options: [Color বা null]
          color: Colors.white,
          // 🏷️ elevation: shadow elevation
          // 🔹 Default: theme
          // 📋 All Options: [double বা null]
          elevation: 4,
          // 🏷️ shape: কার্ড shape
          // 🔹 Default: theme
          // 📋 All Options: [ShapeBorder বা null]
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          // 🏷️ margin: বাইরের ফাঁক
          // 🔹 Default: theme
          // 📋 All Options: [EdgeInsetsGeometry বা null]
          margin: const EdgeInsets.all(16),
          // 🏷️ child: কার্ড content
          // 🔹 Default: null
          // 📋 All Options: [Widget বা null]
          child: const Padding(
            padding: EdgeInsets.all(24),
            child: Text('Card content'),
          ),
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: Card)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 Card ]

📌 Card-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - elevated material surface তৈরি করা।

2. প্যারামিটার ম্যাপিং:
   - উদাহরণে constructor-এর গুরুত্বপূর্ণ parameter-গুলো বাস্তব value দিয়ে দেখানো হয়েছে।
   - layout, style, callback এবং accessibility option-গুলো প্রয়োগসহ ব্যাখ্যা করা হয়েছে।
================================================================================
*/
