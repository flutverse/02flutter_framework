// File: 02.CircleAvatar.dart
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('02.CircleAvatar Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: CircleAvatar(
          // 🏷️ radius: বৃত্তের radius
          // 🔹 Default: 20.0
          // 📋 All Options: [double বা null]
          radius: 56,
          // 🏷️ backgroundColor: background color
          // 🔹 Default: theme
          // 📋 All Options: [Color বা null]
          backgroundColor: Colors.deepPurple,
          // 🏷️ foregroundColor: foreground color
          // 🔹 Default: theme
          // 📋 All Options: [Color বা null]
          foregroundColor: Colors.white,
          // 🏷️ child: avatar content
          // 🔹 Default: null
          // 📋 All Options: [Widget বা null]
          child: const Text('F', style: TextStyle(fontSize: 36)),
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: CircleAvatar)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 CircleAvatar ]

📌 CircleAvatar-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - profile initial-এর circular avatar তৈরি করা।

2. প্যারামিটার ম্যাপিং:
   - উদাহরণে constructor-এর গুরুত্বপূর্ণ parameter-গুলো বাস্তব value দিয়ে দেখানো হয়েছে।
   - layout, style, callback এবং accessibility option-গুলো প্রয়োগসহ ব্যাখ্যা করা হয়েছে।
================================================================================
*/
