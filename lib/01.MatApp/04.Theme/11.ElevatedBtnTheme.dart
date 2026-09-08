// File: 11.ElevatedBtnTheme.dart
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('11.ElevatedBtnTheme Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Theme(
          // 🏷️ data: ElevatedButton style configuration
          // 🔹 Default: default theme
          // 📋 All Options: [ThemeData]
          data: ThemeData(
            useMaterial3: true,
            elevatedButtonTheme: ElevatedButtonThemeData(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.all(16),
              ),
            ),
          ),
          // 🏷️ child: button theme descendant
          // 🔹 Default: required
          // 📋 All Options: [Widget]
          child: ElevatedButton(
            onPressed: () {},
            child: const Text('Elevated action'),
          ),
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: ElevatedButtonThemeData)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 ElevatedButtonThemeData ]

📌 ElevatedButtonThemeData-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - ElevatedButton-এর default style ও color globally নির্ধারণ করা।

2. প্যারামিটার ম্যাপিং:
   - theme configuration-এর গুরুত্বপূর্ণ parameter-গুলো বাস্তব value দিয়ে দেখানো হয়েছে।
   - component theme-এর মাধ্যমে descendant widget-এ consistent visual language প্রয়োগ করা হয়েছে।
================================================================================
*/
