// File: 01.DatePicker.dart
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('01.DatePicker Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: TextButton(
          onPressed: () => showDatePicker(
            context: context,
            firstDate: DateTime(2020),
            lastDate: DateTime(2030),
            initialDate: DateTime.now(),
          ),
          child: const Text('Open DatePicker'),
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
   - calendar থেকে date নির্বাচন করা।

2. প্যারামিটার ম্যাপিং:
   - constructor-এর গুরুত্বপূর্ণ input, state, validation, callback ও accessibility parameter বাস্তব value দিয়ে দেখানো হয়েছে।
================================================================================
*/
