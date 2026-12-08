// File: 06.Spacer.dart
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('06.Spacer Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Row(
          children: [
            const Spacer(flex: 2),
            const Icon(Icons.menu),
            const Spacer(flex: 1),
            const Icon(Icons.search),
            const Spacer(flex: 2),
          ],
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: Spacer)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 Spacer ]

📌 Spacer-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - flexible empty space দিয়ে child-এর মাঝে gap তৈরি করা।

2. প্যারামিটার ম্যাপিং:
   - constructor-এর layout, sizing, direction, child এবং callback parameter-গুলো বাস্তব value দিয়ে দেখানো হয়েছে।
================================================================================
*/
