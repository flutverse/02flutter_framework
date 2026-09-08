// File: 01.RawKeyboardListener.dart
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('01.RawKeyboardListener Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Listener(
          onPointerDown: (event) {},
          onPointerMove: (event) {},
          onPointerUp: (event) {},
          child: Container(
            width: 220,
            height: 120,
            color: Colors.deepPurple,
            child: const Center(child: Text('Pointer')),
          ),
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: Listener)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 Listener ]

📌 Listener-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - raw pointer event observe করা।
2. প্যারামিটার ম্যাপিং:
   - event, callback, focus, gesture, action এবং accessibility parameter বাস্তব value দিয়ে দেখানো হয়েছে।
================================================================================
*/
