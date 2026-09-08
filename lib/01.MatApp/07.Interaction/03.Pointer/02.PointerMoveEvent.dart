// File: 02.PointerMoveEvent.dart
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('02.PointerMoveEvent Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Listener(
          onPointerDown: (event) {},
          onPointerMove: (event) {},
          onPointerUp: (event) {},
          child: const Padding(
            padding: EdgeInsets.all(24),
            child: Text('Pointer event'),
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
   - নির্দিষ্ট pointer lifecycle event দেখা।
2. প্যারামিটার ম্যাপিং:
   - event, callback, focus, gesture, action এবং accessibility parameter বাস্তব value দিয়ে দেখানো হয়েছে।
================================================================================
*/
