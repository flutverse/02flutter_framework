// File: 02.ThemeData.dart
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('02.ThemeData Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Theme(
          // 🏷️ data: Material visual system-এর সম্পূর্ণ configuration
          // 🔹 Default: default ThemeData
          // 📋 All Options: [ThemeData]
          data: ThemeData(
            useMaterial3: true,
            colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
            brightness: Brightness.light,
          ),
          // 🏷️ child: configuration-এর target subtree
          // 🔹 Default: required
          // 📋 All Options: [Widget]
          child: ElevatedButton(
            onPressed: () {},
            child: const Text('ThemeData button'),
          ),
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: ThemeData)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 ThemeData ]

📌 ThemeData-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - Material application-এর global visual configuration তৈরি করা।

2. প্যারামিটার ম্যাপিং:
   - theme configuration-এর গুরুত্বপূর্ণ parameter-গুলো বাস্তব value দিয়ে দেখানো হয়েছে।
   - component theme-এর মাধ্যমে descendant widget-এ consistent visual language প্রয়োগ করা হয়েছে।
================================================================================
*/
