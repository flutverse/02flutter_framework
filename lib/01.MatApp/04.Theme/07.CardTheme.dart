// File: 07.CardTheme.dart
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('07.CardTheme Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Theme(
          // 🏷️ data: Card component configuration
          // 🔹 Default: default CardThemeData
          // 📋 All Options: [ThemeData]
          data: ThemeData(
            cardTheme: CardThemeData(
              color: Colors.white,
              elevation: 6,
              margin: const EdgeInsets.all(12),
            ),
            useMaterial3: true,
          ),
          // 🏷️ child: card theme descendant
          // 🔹 Default: required
          // 📋 All Options: [Widget]
          child: const Card(
            child: Padding(
              padding: EdgeInsets.all(24),
              child: Text('Card theme'),
            ),
          ),
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: CardThemeData)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 CardThemeData ]

📌 CardThemeData-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - Card-এর surface, elevation ও margin globally configure করা।

2. প্যারামিটার ম্যাপিং:
   - theme configuration-এর গুরুত্বপূর্ণ parameter-গুলো বাস্তব value দিয়ে দেখানো হয়েছে।
   - component theme-এর মাধ্যমে descendant widget-এ consistent visual language প্রয়োগ করা হয়েছে।
================================================================================
*/
