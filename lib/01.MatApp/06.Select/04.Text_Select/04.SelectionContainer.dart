// File: 04.SelectionContainer.dart
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('04.SelectionContainer Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: SelectionContainer.disabled(
          child: const Text(
            'এই text selection container-এ নির্বাচন disabled',
            style: TextStyle(fontSize: 20),
          ),
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: SelectionContainer)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 SelectionContainer ]

📌 SelectionContainer-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - নির্দিষ্ট subtree-তে selection enable বা disable করা।
2. প্যারামিটার ম্যাপিং:
   - selection state, callback, value ও accessibility parameter বাস্তব উদাহরণে দেখানো হয়েছে।
================================================================================
*/
