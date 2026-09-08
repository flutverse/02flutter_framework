// File: 04.FilterChip.dart
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('04.FilterChip Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: FilterChip(
          // 🏷️ label: filter label
          // 🔹 Default: required
          // 📋 All Options: [Widget]
          label: const Text('Dart'),
          // 🏷️ selected: filter state
          // 🔹 Default: required
          // 📋 All Options: [bool]
          selected: true,
          // 🏷️ onSelected: filter callback
          // 🔹 Default: required
          // 📋 All Options: [ValueChanged<bool>]
          onSelected: (value) {},
          // 🏷️ checkmarkColor: check color
          // 🔹 Default: null
          // 📋 All Options: [Color বা null]
          checkmarkColor: Colors.deepPurple,
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: FilterChip)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 FilterChip ]

📌 FilterChip-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - selected filter option দেখানো।

2. প্যারামিটার ম্যাপিং:
   - উদাহরণে constructor-এর গুরুত্বপূর্ণ parameter-গুলো বাস্তব value দিয়ে দেখানো হয়েছে।
   - layout, style, callback এবং accessibility option-গুলো প্রয়োগসহ ব্যাখ্যা করা হয়েছে।
================================================================================
*/
