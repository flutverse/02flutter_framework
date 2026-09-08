// File: 03.ChoiceChip.dart
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('03.ChoiceChip Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: ChoiceChip(
          // 🏷️ label: choice label
          // 🔹 Default: required
          // 📋 All Options: [Widget]
          label: const Text('Selected'),
          // 🏷️ selected: selected state
          // 🔹 Default: required
          // 📋 All Options: [bool]
          selected: true,
          // 🏷️ onSelected: selection callback
          // 🔹 Default: required
          // 📋 All Options: [ValueChanged<bool>]
          onSelected: (value) {},
          // 🏷️ avatar: avatar
          // 🔹 Default: null
          // 📋 All Options: [Widget বা null]
          avatar: const Icon(Icons.check),
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: ChoiceChip)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 ChoiceChip ]

📌 ChoiceChip-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - একটি choice-এর selected state দেখানো।

2. প্যারামিটার ম্যাপিং:
   - উদাহরণে constructor-এর গুরুত্বপূর্ণ parameter-গুলো বাস্তব value দিয়ে দেখানো হয়েছে।
   - layout, style, callback এবং accessibility option-গুলো প্রয়োগসহ ব্যাখ্যা করা হয়েছে।
================================================================================
*/
