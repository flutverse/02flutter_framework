// File: 01.GestureDetector.dart
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('01.GestureDetector Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: GestureDetector(
          onTap: () {},
          onDoubleTap: () {},
          onLongPress: () {},
          onPanUpdate: (details) {},
          child: Container(
            width: 220,
            height: 120,
            color: Colors.deepPurple,
            child: const Center(child: Text('Gesture')),
          ),
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: GestureDetector)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 GestureDetector ]

📌 GestureDetector-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - tap, long press ও pan gesture ধরানো।
2. প্যারামিটার ম্যাপিং:
   - event, callback, focus, gesture, action এবং accessibility parameter বাস্তব value দিয়ে দেখানো হয়েছে।
================================================================================
*/
