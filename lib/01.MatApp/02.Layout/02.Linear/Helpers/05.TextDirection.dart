// File: 05.TextDirection.dart
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('05.TextDirection Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Row(
          textDirection: TextDirection.rtl,
          children: [
            Container(width: 80, height: 80, color: Colors.deepPurple),
            SizedBox(width: 10),
            Container(width: 80, height: 80, color: Colors.orange),
            SizedBox(width: 10),
            Container(width: 80, height: 80, color: Colors.green),
          ],
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: Row)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 Row ]

📌 Row-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - Row-এর main axis, cross axis, size এবং direction-এর আচরণ বোঝানো।

2. প্যারামিটার ম্যাপিং:
   - constructor-এর layout, sizing, direction, child এবং callback parameter-গুলো বাস্তব value দিয়ে দেখানো হয়েছে।
================================================================================
*/
