// File: 06.IconButton.dart
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('06.IconButton Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: IconButton(
          onPressed: () {},
          tooltip: 'Settings',
          icon: const Icon(Icons.settings),
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: IconButton)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 IconButton ]

📌 IconButton-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - icon-based compact action তৈরি করা।
2. প্যারামিটার ম্যাপিং:
   - event, callback, focus, gesture, action এবং accessibility parameter বাস্তব value দিয়ে দেখানো হয়েছে।
================================================================================
*/
