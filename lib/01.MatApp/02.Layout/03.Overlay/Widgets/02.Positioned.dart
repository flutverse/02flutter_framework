// File: 02.Positioned.dart
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('02.Positioned Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Stack(
          children: [
            Container(
              width: 220,
              height: 140,
              color: Colors.deepPurple.shade100,
            ),
            const Positioned(
              top: 16,
              right: 16,
              child: Icon(Icons.star, color: Colors.orange),
            ),
          ],
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: Positioned)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 Positioned ]

📌 Positioned-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - Stack-এর ভিতরে child-এর exact edge position নির্ধারণ করা।

2. প্যারামিটার ম্যাপিং:
   - constructor-এর layout, sizing, direction, child এবং callback parameter-গুলো বাস্তব value দিয়ে দেখানো হয়েছে।
================================================================================
*/
