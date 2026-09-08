// File: 04.TextTheme.dart
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('04.TextTheme Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Theme(
          // 🏷️ data: typography scale
          // 🔹 Default: default TextTheme
          // 📋 All Options: [ThemeData]
          data: ThemeData(
            textTheme: const TextTheme(
              headlineMedium: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.deepPurple,
              ),
              bodyLarge: TextStyle(fontSize: 18),
            ),
            useMaterial3: true,
          ),
          // 🏷️ child: text theme descendant
          // 🔹 Default: required
          // 📋 All Options: [Widget]
          child: Builder(
            builder: (context) => Text(
              'Headline typography',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ),
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: TextTheme)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 TextTheme ]

📌 TextTheme-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - TextTheme-এর semantic typography scale ব্যবহার করা।

2. প্যারামিটার ম্যাপিং:
   - theme configuration-এর গুরুত্বপূর্ণ parameter-গুলো বাস্তব value দিয়ে দেখানো হয়েছে।
   - component theme-এর মাধ্যমে descendant widget-এ consistent visual language প্রয়োগ করা হয়েছে।
================================================================================
*/
