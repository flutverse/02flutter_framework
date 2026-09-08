// File: 01.OverlayEntry.dart
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('01.OverlayEntry Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Builder(
          builder: (context) => TextButton(
            onPressed: () {
              final overlay = Overlay.of(context);
              final entry = OverlayEntry(
                builder: (context) => const Positioned(
                  top: 120,
                  left: 80,
                  child: Material(child: Text('Overlay entry')),
                ),
              );
              overlay.insert(entry);
            },
            child: const Text('Show overlay'),
          ),
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: Overlay)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 Overlay ]

📌 Overlay-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - overlay stack-এ floating entry যোগ করা।
2. প্যারামিটার ম্যাপিং:
   - event, callback, focus, gesture, action এবং accessibility parameter বাস্তব value দিয়ে দেখানো হয়েছে।
================================================================================
*/
