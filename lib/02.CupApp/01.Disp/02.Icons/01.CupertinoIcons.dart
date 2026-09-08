// File: 01.CupertinoIcons.dart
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
        title: const Text('CupertinoIcons Practice'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Icon(
          // 🏷️ icon: Cupertino glyph নির্বাচন
          // 🔹 Default: required
          // 📋 All Options: [CupertinoIcons-এর IconData]
          CupertinoIcons.heart_fill,
          // 🏷️ size: glyph-এর ব্যাস
          // 🔹 Default: 24.0
          // 📋 All Options: [double বা null]
          size: 72,
          // 🏷️ color: glyph-এর রং
          // 🔹 Default: ambient icon color
          // 📋 All Options: [Color বা null]
          color: CupertinoColors.systemPink,
          // 🏷️ semanticLabel: accessibility নাম
          // 🔹 Default: null
          // 📋 All Options: [String বা null]
          semanticLabel: 'Favorite',
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 আর্কিটেকচারাল সামারি (Learning Widget: CupertinoIcons)
================================================================================
📌 উইজেট ট্রি:
   MaterialApp ➔ Scaffold ➔ AppBar ➔ Center ➔ Icon

📌 মূল উদ্দেশ্য:
   CupertinoIcons-এর Apple-style IconData ব্যবহার করে একটি হৃদয় glyph আঁকা।

📌 প্যারামিটার ম্যাপিং:
   icon glyph বেছে নেয়, size মাপ নির্ধারণ করে, color রং দেয় এবং semanticLabel
   screen reader-এর জন্য অর্থপূর্ণ নাম সরবরাহ করে।
================================================================================
*/
