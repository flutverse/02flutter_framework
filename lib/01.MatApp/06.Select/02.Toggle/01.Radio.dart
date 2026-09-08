// File: 01.Radio.dart
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('01.Radio Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Radio<String>(
          value: 'one',
          groupValue: 'one',
          onChanged: (value) {},
          fillColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.selected)) {
              return Colors.deepPurple;
            }
            return Colors.grey;
          }),
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: Radio<String>)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 Radio<String> ]

📌 Radio<String>-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - একটি radio group থেকে single choice নেওয়া।
2. প্যারামিটার ম্যাপিং:
   - selection state, callback, value ও accessibility parameter বাস্তব উদাহরণে দেখানো হয়েছে।
================================================================================
*/
