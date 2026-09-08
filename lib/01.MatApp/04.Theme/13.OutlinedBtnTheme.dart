// File: 13.OutlinedBtnTheme.dart
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('13.OutlinedBtnTheme Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Theme(
          // 🏷️ data: OutlinedButton style configuration
          // 🔹 Default: default theme
          // 📋 All Options: [ThemeData]
          data: ThemeData(
            useMaterial3: true,
            outlinedButtonTheme: OutlinedButtonThemeData(
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: Colors.deepPurple, width: 2),
              ),
            ),
          ),
          // 🏷️ child: button theme descendant
          // 🔹 Default: required
          // 📋 All Options: [Widget]
          child: OutlinedButton(
            onPressed: () {},
            child: const Text('Outlined action'),
          ),
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: OutlinedButtonThemeData)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 OutlinedButtonThemeData ]

📌 OutlinedButtonThemeData-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - OutlinedButton-এর border ও style globally নির্ধারণ করা।

2. প্যারামিটার ম্যাপিং:
   - theme configuration-এর গুরুত্বপূর্ণ parameter-গুলো বাস্তব value দিয়ে দেখানো হয়েছে।
   - component theme-এর মাধ্যমে descendant widget-এ consistent visual language প্রয়োগ করা হয়েছে।
================================================================================
*/
