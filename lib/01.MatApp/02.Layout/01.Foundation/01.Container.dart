// File: 01.Container.dart
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('01.Container Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Container(
          width: 220,
          height: 140,
          alignment: Alignment.center,
          padding: const EdgeInsets.all(16),
          margin: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.deepPurple.shade100,
            borderRadius: BorderRadius.circular(16),
          ),
          child: const Text("Container"),
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: Container)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 Container ]

📌 Container-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - একটি box-এর size, padding, margin ও decoration নিয়ন্ত্রণ করা।

2. প্যারামিটার ম্যাপিং:
   - constructor-এর layout, sizing, direction, child এবং callback parameter-গুলো বাস্তব value দিয়ে দেখানো হয়েছে।
================================================================================
*/
