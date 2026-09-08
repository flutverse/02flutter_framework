// File: 01.CupertinoActivityIndicator.dart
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
        title: const Text('CupertinoActivityIndicator Practice'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: const Center(
        child: CupertinoActivityIndicator(
          // 🏷️ color: spinner tick-এর রং
          // 🔹 Default: native iOS-এর dynamic color
          // 📋 All Options: [Color বা null]
          color: CupertinoColors.activeBlue,
          // 🏷️ animating: spinner ঘোরা চালু রাখে
          // 🔹 Default: true
          // 📋 All Options: [true বা false]
          animating: true,
          // 🏷️ radius: spinner-এর অর্ধ-ব্যাস
          // 🔹 Default: 10.0
          // 📋 All Options: [positive double]
          radius: 18,
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 আর্কিটেকচারাল সামারি (Learning Widget: CupertinoActivityIndicator)
================================================================================
📌 উইজেট ট্রি:
   MaterialApp ➔ Scaffold ➔ AppBar ➔ Center ➔ CupertinoActivityIndicator

📌 মূল উদ্দেশ্য:
   asynchronous কাজ চলার সময় native iOS-ধাঁচের ঘূর্ণায়মান progress indicator
   দেখানো।

📌 প্যারামিটার ম্যাপিং:
   color tick-এর রং, animating animation state এবং radius indicator-এর মাপ
   নিয়ন্ত্রণ করে।
================================================================================
*/
