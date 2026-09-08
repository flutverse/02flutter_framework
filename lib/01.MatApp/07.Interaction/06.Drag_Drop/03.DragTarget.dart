// File: 03.DragTarget.dart
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('03.DragTarget Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: DragTarget<String>(
          onAcceptWithDetails: (details) {},
          builder: (context, candidates, rejected) => Container(
            width: 220,
            height: 120,
            color: Colors.deepPurple.shade100,
            child: const Center(child: Text('Drop here')),
          ),
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: DragTarget<String>)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 DragTarget<String> ]

📌 DragTarget<String>-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - draggable item গ্রহণের drop target তৈরি করা।
2. প্যারামিটার ম্যাপিং:
   - event, callback, focus, gesture, action এবং accessibility parameter বাস্তব value দিয়ে দেখানো হয়েছে।
================================================================================
*/
