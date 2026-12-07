// File: 05.Flexible.dart
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('05.Flexible Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Row(
          children: [
            Flexible(child: Container(height: 80, color: Colors.blue)),
            Container(width: 80, height: 80, color: Colors.orange),
          ],
        ),
      ),
    ),
  );
}

/*
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: Flexible)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 Flexible ]

📌 Flexible-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - child-কে flex-এর মধ্যে loose বা tight fit দেওয়া।

2. প্যারামিটার ম্যাপিং:
   - constructor-এর layout, sizing, direction, child এবং callback parameter-গুলো বাস্তব value দিয়ে দেখানো হয়েছে।
================================================================================
*/
