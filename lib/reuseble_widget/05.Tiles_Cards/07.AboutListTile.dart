// File: 07.AboutListTile.dart
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('07.AboutListTile Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: AboutListTile(
          // 🏷️ applicationName: app name
          // 🔹 Default: null
          // 📋 All Options: [String বা null]
          applicationName: 'Flutter Learning',
          // 🏷️ applicationVersion: version
          // 🔹 Default: null
          // 📋 All Options: [String বা null]
          applicationVersion: '1.0.0',
          // 🏷️ applicationIcon: app icon
          // 🔹 Default: null
          // 📋 All Options: [Widget বা null]
          applicationIcon: const Icon(Icons.flutter_dash),
          // 🏷️ child: about text
          // 🔹 Default: null
          // 📋 All Options: [Widget বা null]
          child: const Text('Single-file lessons'),
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: AboutListTile)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 AboutListTile ]

📌 AboutListTile-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - application metadata-এর about row দেখানো।

2. প্যারামিটার ম্যাপিং:
   - উদাহরণে constructor-এর গুরুত্বপূর্ণ parameter-গুলো বাস্তব value দিয়ে দেখানো হয়েছে।
   - layout, style, callback এবং accessibility option-গুলো প্রয়োগসহ ব্যাখ্যা করা হয়েছে।
================================================================================
*/
