// File: 01.ClipboardData.dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('01.ClipboardData Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: TextButton(
          onPressed: () =>
              Clipboard.setData(const ClipboardData(text: 'Copied text')),
          child: const Text('Copy to clipboard'),
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: TextButton)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 TextButton ]

📌 TextButton-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - ClipboardData দিয়ে text copy operation করা।

2. প্যারামিটার ম্যাপিং:
   - constructor-এর গুরুত্বপূর্ণ input, state, validation, callback ও accessibility parameter বাস্তব value দিয়ে দেখানো হয়েছে।
================================================================================
*/
