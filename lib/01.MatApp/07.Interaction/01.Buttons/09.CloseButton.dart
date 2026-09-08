// File: 09.CloseButton.dart
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('09.CloseButton Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(child: CloseButton(onPressed: () {})),
    ),
  );
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: CloseButton)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 CloseButton ]

📌 CloseButton-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - current surface close করার button দেখানো।
2. প্যারামিটার ম্যাপিং:
   - event, callback, focus, gesture, action এবং accessibility parameter বাস্তব value দিয়ে দেখানো হয়েছে।
================================================================================
*/
