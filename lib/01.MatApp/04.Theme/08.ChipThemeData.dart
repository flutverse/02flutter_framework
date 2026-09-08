// File: 08.ChipThemeData.dart
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('08.ChipThemeData Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Theme(
          // 🏷️ data: Chip component configuration
          // 🔹 Default: default ChipThemeData
          // 📋 All Options: [ThemeData]
          data: ThemeData(
            chipTheme: ChipThemeData(
              backgroundColor: Colors.deepPurple.shade50,
              labelStyle: const TextStyle(color: Colors.deepPurple),
            ),
            useMaterial3: true,
          ),
          // 🏷️ child: chip theme descendant
          // 🔹 Default: required
          // 📋 All Options: [Widget]
          child: const Chip(label: Text('Themed chip')),
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: ChipThemeData)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 ChipThemeData ]

📌 ChipThemeData-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - সব Chip-এর background ও label style একসঙ্গে theme করা।

2. প্যারামিটার ম্যাপিং:
   - theme configuration-এর গুরুত্বপূর্ণ parameter-গুলো বাস্তব value দিয়ে দেখানো হয়েছে।
   - component theme-এর মাধ্যমে descendant widget-এ consistent visual language প্রয়োগ করা হয়েছে।
================================================================================
*/
