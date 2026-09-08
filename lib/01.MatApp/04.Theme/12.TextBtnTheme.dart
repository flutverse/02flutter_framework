// File: 12.TextBtnTheme.dart
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('12.TextBtnTheme Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Theme(
          // 🏷️ data: TextButton style configuration
          // 🔹 Default: default theme
          // 📋 All Options: [ThemeData]
          data: ThemeData(
            useMaterial3: true,
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(
                foregroundColor: Colors.deepPurple,
                textStyle: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ),
          // 🏷️ child: button theme descendant
          // 🔹 Default: required
          // 📋 All Options: [Widget]
          child: TextButton(onPressed: () {}, child: const Text('Text action')),
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: TextButtonThemeData)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 TextButtonThemeData ]

📌 TextButtonThemeData-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - TextButton-এর default typography ও foreground style theme করা।

2. প্যারামিটার ম্যাপিং:
   - theme configuration-এর গুরুত্বপূর্ণ parameter-গুলো বাস্তব value দিয়ে দেখানো হয়েছে।
   - component theme-এর মাধ্যমে descendant widget-এ consistent visual language প্রয়োগ করা হয়েছে।
================================================================================
*/
