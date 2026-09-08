// File: 01.Theme.dart
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('01.Theme Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Theme(
          // 🏷️ data: subtree-এর ThemeData
          // 🔹 Default: ambient ThemeData
          // 📋 All Options: [ThemeData]
          data: ThemeData(
            colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
            useMaterial3: true,
          ),
          // 🏷️ child: theme পাওয়া subtree
          // 🔹 Default: required
          // 📋 All Options: [Widget]
          child: const Padding(
            padding: EdgeInsets.all(24),
            child: Text('Themed content'),
          ),
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: Theme)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 Theme ]

📌 Theme-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - একটি subtree-তে আলাদা ThemeData প্রয়োগ করা।

2. প্যারামিটার ম্যাপিং:
   - theme configuration-এর গুরুত্বপূর্ণ parameter-গুলো বাস্তব value দিয়ে দেখানো হয়েছে।
   - component theme-এর মাধ্যমে descendant widget-এ consistent visual language প্রয়োগ করা হয়েছে।
================================================================================
*/
