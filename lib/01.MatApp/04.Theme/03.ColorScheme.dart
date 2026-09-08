// File: 03.ColorScheme.dart
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('03.ColorScheme Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Theme(
          // 🏷️ data: seed থেকে semantic color roles
          // 🔹 Default: default scheme
          // 📋 All Options: [ColorScheme]
          data: ThemeData(
            colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
            useMaterial3: true,
          ),
          // 🏷️ child: scheme ব্যবহারকারী widget
          // 🔹 Default: required
          // 📋 All Options: [Widget]
          child: Builder(
            builder: (context) => Container(
              color: Theme.of(context).colorScheme.primaryContainer,
              padding: const EdgeInsets.all(24),
              child: Text(
                'ColorScheme',
                style: TextStyle(
                  color: Theme.of(context).colorScheme.onPrimaryContainer,
                ),
              ),
            ),
          ),
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: ColorScheme)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 ColorScheme ]

📌 ColorScheme-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - primary, surface ও on-color semantic roles ব্যবহার করা।

2. প্যারামিটার ম্যাপিং:
   - theme configuration-এর গুরুত্বপূর্ণ parameter-গুলো বাস্তব value দিয়ে দেখানো হয়েছে।
   - component theme-এর মাধ্যমে descendant widget-এ consistent visual language প্রয়োগ করা হয়েছে।
================================================================================
*/
