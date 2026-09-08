// File: 16.Dark_Light_Switch.dart
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('16.Dark Light Switch Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Theme(
          // 🏷️ data: selected brightness theme
          // 🔹 Default: ambient theme
          // 📋 All Options: [ThemeData]
          data: ThemeData(
            brightness: Brightness.dark,
            colorScheme: ColorScheme.fromSeed(
              seedColor: Colors.deepPurple,
              brightness: Brightness.dark,
            ),
            useMaterial3: true,
          ),
          // 🏷️ child: dark theme descendant
          // 🔹 Default: required
          // 📋 All Options: [Widget]
          child: const Padding(
            padding: EdgeInsets.all(24),
            child: Text(
              'Dark theme preview',
              style: TextStyle(color: Colors.white),
            ),
          ),
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: ThemeMode)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 ThemeMode ]

📌 ThemeMode-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - dark ও light ThemeMode ব্যবহারের preview দেখানো।

2. প্যারামিটার ম্যাপিং:
   - theme configuration-এর গুরুত্বপূর্ণ parameter-গুলো বাস্তব value দিয়ে দেখানো হয়েছে।
   - component theme-এর মাধ্যমে descendant widget-এ consistent visual language প্রয়োগ করা হয়েছে।
================================================================================
*/
