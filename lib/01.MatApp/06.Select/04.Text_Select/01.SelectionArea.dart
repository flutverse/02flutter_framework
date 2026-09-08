// File: 01.SelectionArea.dart
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('01.SelectionArea Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: SelectionArea(
          child: const Text(
            'এই paragraph-এর যেকোনো অংশ drag করে select করুন',
            style: TextStyle(fontSize: 20),
          ),
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: SelectionArea)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 SelectionArea ]

📌 SelectionArea-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - একটি subtree-এর text selection সক্ষম করা।
2. প্যারামিটার ম্যাপিং:
   - selection state, callback, value ও accessibility parameter বাস্তব উদাহরণে দেখানো হয়েছে।
================================================================================
*/
