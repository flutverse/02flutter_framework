// File: 01.Chip.dart
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('01.Chip Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Chip(
          // 🏷️ avatar: leading avatar
          // 🔹 Default: null
          // 📋 All Options: [Widget বা null]
          avatar: const Icon(Icons.tag, size: 18),
          // 🏷️ label: chip label
          // 🔹 Default: required
          // 📋 All Options: [Widget]
          label: const Text('Flutter'),
          // 🏷️ backgroundColor: chip background
          // 🔹 Default: theme
          // 📋 All Options: [Color বা null]
          backgroundColor: Colors.deepPurple.shade50,
          // 🏷️ padding: inner padding
          // 🔹 Default: theme
          // 📋 All Options: [EdgeInsetsGeometry বা null]
          padding: const EdgeInsets.all(8),
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: Chip)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 Chip ]

📌 Chip-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - category label chip দেখানো।

2. প্যারামিটার ম্যাপিং:
   - উদাহরণে constructor-এর গুরুত্বপূর্ণ parameter-গুলো বাস্তব value দিয়ে দেখানো হয়েছে।
   - layout, style, callback এবং accessibility option-গুলো প্রয়োগসহ ব্যাখ্যা করা হয়েছে।
================================================================================
*/
