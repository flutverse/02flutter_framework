// File: 05.InputChip.dart
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('05.InputChip Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: InputChip(
          // 🏷️ label: input label
          // 🔹 Default: required
          // 📋 All Options: [Widget]
          label: const Text('flutter.dev'),
          // 🏷️ onPressed: tap callback
          // 🔹 Default: null
          // 📋 All Options: [VoidCallback বা null]
          onPressed: () {},
          // 🏷️ onDeleted: delete callback
          // 🔹 Default: null
          // 📋 All Options: [VoidCallback বা null]
          onDeleted: () {},
          // 🏷️ deleteIcon: delete icon
          // 🔹 Default: null
          // 📋 All Options: [Widget বা null]
          deleteIcon: const Icon(Icons.close),
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: InputChip)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 InputChip ]

📌 InputChip-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - removable user-entered token দেখানো।

2. প্যারামিটার ম্যাপিং:
   - উদাহরণে constructor-এর গুরুত্বপূর্ণ parameter-গুলো বাস্তব value দিয়ে দেখানো হয়েছে।
   - layout, style, callback এবং accessibility option-গুলো প্রয়োগসহ ব্যাখ্যা করা হয়েছে।
================================================================================
*/
