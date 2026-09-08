// File: 10.InputDecorTheme.dart
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('10.InputDecorTheme Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Theme(
          // 🏷️ data: input decoration configuration
          // 🔹 Default: default InputDecorationThemeData
          // 📋 All Options: [ThemeData]
          data: ThemeData(
            inputDecorationTheme: const InputDecorationThemeData(
              border: OutlineInputBorder(),
              filled: true,
              fillColor: Color(0xFFF3EEFF),
            ),
            useMaterial3: true,
          ),
          // 🏷️ child: input theme descendant
          // 🔹 Default: required
          // 📋 All Options: [Widget]
          child: const SizedBox(
            width: 260,
            child: TextField(decoration: InputDecoration(labelText: 'Name')),
          ),
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: InputDecorationThemeData)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 InputDecorationThemeData ]

📌 InputDecorationThemeData-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - TextField-এর border, fill ও label decoration theme করা।

2. প্যারামিটার ম্যাপিং:
   - theme configuration-এর গুরুত্বপূর্ণ parameter-গুলো বাস্তব value দিয়ে দেখানো হয়েছে।
   - component theme-এর মাধ্যমে descendant widget-এ consistent visual language প্রয়োগ করা হয়েছে।
================================================================================
*/
