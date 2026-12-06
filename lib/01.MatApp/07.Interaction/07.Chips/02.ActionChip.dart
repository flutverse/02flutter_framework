// File: 02.ActionChip.dart
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('02.ActionChip Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: ActionChip(
          // 🏷️ label: action label
          // 🔹 Default: required
          // 📋 All Options: [Widget]
          label: const Text('Run action'),
          // 🏷️ onPressed: tap callback
          // 🔹 Default: null
          // 📋 All Options: [VoidCallback বা null]
          onPressed: () {},
          // 🏷️ avatar: leading avatar
          // 🔹 Default: null
          // 📋 All Options: [Widget বা null]
          avatar: const Icon(Icons.play_arrow),
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: ActionChip)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 ActionChip ]

📌 ActionChip-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - compact tappable action chip তৈরি করা।

2. প্যারামিটার ম্যাপিং:
   - উদাহরণে constructor-এর গুরুত্বপূর্ণ parameter-গুলো বাস্তব value দিয়ে দেখানো হয়েছে।
   - layout, style, callback এবং accessibility option-গুলো প্রয়োগসহ ব্যাখ্যা করা হয়েছে।
================================================================================
*/
