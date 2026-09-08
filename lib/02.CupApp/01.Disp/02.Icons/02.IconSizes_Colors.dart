// File: 02.IconSizes_Colors.dart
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
        title: const Text('Icon Sizes and Colors Practice'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Icon(
          // 🏷️ icon: প্রদর্শিত Cupertino icon
          // 🔹 Default: required
          // 📋 All Options: [IconData]
          CupertinoIcons.bell_fill,
          // 🏷️ size: icon-এর logical pixel মাপ
          // 🔹 Default: 24.0
          // 📋 All Options: [double বা null]
          size: 96,
          // 🏷️ color: icon-এর foreground রং
          // 🔹 Default: theme-এর icon color
          // 📋 All Options: [Color বা null]
          color: CupertinoColors.activeBlue,
          // 🏷️ semanticLabel: icon-এর accessibility বর্ণনা
          // 🔹 Default: null
          // 📋 All Options: [String বা null]
          semanticLabel: 'Notifications',
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 আর্কিটেকচারাল সামারি (Learning Widget: Icon size/color)
================================================================================
📌 উইজেট ট্রি:
   MaterialApp ➔ Scaffold ➔ AppBar ➔ Center ➔ Icon

📌 মূল উদ্দেশ্য:
   একই Cupertino glyph-এ size বাড়িয়ে এবং CupertinoColors.activeBlue প্রয়োগ করে
   icon-এর visual emphasis দেখানো।

📌 প্যারামিটার ম্যাপিং:
   size logical pixel dimension এবং color foreground paint নিয়ন্ত্রণ করে; label
   accessibility অর্থ বজায় রাখে।
================================================================================
*/
