// File: 16.UnconstrainedBox.dart
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('16.UnconstrainedBox Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: UnconstrainedBox(
          alignment: Alignment.center,
          constrainedAxis: Axis.horizontal,
          child: Container(width: 260, height: 100, color: Colors.deepPurple),
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: UnconstrainedBox)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 UnconstrainedBox ]

📌 UnconstrainedBox-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - একটি axis-এর imposed constraint সরিয়ে দেওয়া।

2. প্যারামিটার ম্যাপিং:
   - constructor-এর layout, sizing, direction, child এবং callback parameter-গুলো বাস্তব value দিয়ে দেখানো হয়েছে।
================================================================================
*/
