// File: 02.BouncingScrollPhysics.dart
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('BouncingScrollPhysics Practice'),
        backgroundColor: Colors.deepOrange,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: SizedBox(
          width: 340,
          height: 520,
          child: ListView(
            // 🏷️ physics: scroll behavior and overscroll animation
            // 🔹 Default: AlwaysScrollableScrollPhysics
            // 📋 All Options: [ScrollPhysics subclasses, যেমন: BouncingScrollPhysics, ClampingScrollPhysics]
            physics: const BouncingScrollPhysics(),
            children: List.generate(
              20,
              (index) => Container(
                margin: const EdgeInsets.all(8),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: CupertinoColors.systemOrange.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text('Bounce item ${index + 1}'),
              ),
            ),
          ),
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: BouncingScrollPhysics)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ AppBar ➔ Center ➔ SizedBox ➔ ListView

📌 BouncingScrollPhysics-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - iOS-ধাঁচে overscroll effect তৈরি করে, যেখানে scrollের শেষে বাউন্স করার মতো animation দেখা যায়।

2. প্যারামিটার ম্যাপিং:
   - physics scroll behavior কনট্রোল করে; এতে overscroll, friction, এবং edge rebound effects সংযুক্ত হয়।
================================================================================
*/
