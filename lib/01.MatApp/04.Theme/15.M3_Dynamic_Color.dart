// File: 15.M3_Dynamic_Color.dart
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('15.M3 Dynamic Color Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Theme(
          // 🏷️ data: seed-based Material 3 color system
          // 🔹 Default: default ThemeData
          // 📋 All Options: [ThemeData]
          data: ThemeData(
            colorScheme: ColorScheme.fromSeed(
              seedColor: Colors.indigo,
              brightness: Brightness.light,
            ),
            useMaterial3: true,
          ),
          // 🏷️ child: dynamic scheme descendant
          // 🔹 Default: required
          // 📋 All Options: [Widget]
          child: Builder(
            builder: (context) => Container(
              color: Theme.of(context).colorScheme.secondaryContainer,
              padding: const EdgeInsets.all(24),
              child: const Text('Material 3 dynamic color'),
            ),
          ),
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: ColorScheme.fromSeed)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 ColorScheme.fromSeed ]

📌 ColorScheme.fromSeed-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - seed color থেকে Material 3 semantic palette তৈরি করা।

2. প্যারামিটার ম্যাপিং:
   - theme configuration-এর গুরুত্বপূর্ণ parameter-গুলো বাস্তব value দিয়ে দেখানো হয়েছে।
   - component theme-এর মাধ্যমে descendant widget-এ consistent visual language প্রয়োগ করা হয়েছে।
================================================================================
*/
