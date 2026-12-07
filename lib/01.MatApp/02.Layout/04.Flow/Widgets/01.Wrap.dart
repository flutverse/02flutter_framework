// File: 01.Wrap.dart
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('01.Wrap Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Wrap(
          direction: Axis.horizontal,
          alignment: WrapAlignment.center,
          runAlignment: WrapAlignment.center,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: 8,
          runSpacing: 8,
          children: const [
            Chip(label: Text("One")),
            Chip(label: Text("Two")),
            Chip(label: Text("Three")),
          ],
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: Wrap)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 Wrap ]

📌 Wrap-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - জায়গা শেষ হলে child-কে পরের run-এ পাঠানো।

2. প্যারামিটার ম্যাপিং:
   - constructor-এর layout, sizing, direction, child এবং callback parameter-গুলো বাস্তব value দিয়ে দেখানো হয়েছে।
================================================================================
*/
