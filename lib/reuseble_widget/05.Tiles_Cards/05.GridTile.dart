// File: 05.GridTile.dart
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('05.GridTile Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: GridTile(
          // 🏷️ header: উপরের overlay
          // 🔹 Default: null
          // 📋 All Options: [Widget বা null]
          header: const GridTileBar(title: Text('Header')),
          // 🏷️ footer: নিচের overlay
          // 🔹 Default: null
          // 📋 All Options: [Widget বা null]
          footer: const GridTileBar(title: Text('Footer')),
          // 🏷️ child: tile content
          // 🔹 Default: required
          // 📋 All Options: [Widget]
          child: Container(height: 180, color: Colors.deepPurple),
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: GridTile)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 GridTile ]

📌 GridTile-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - grid cell-এর header, content ও footer সাজানো।

2. প্যারামিটার ম্যাপিং:
   - উদাহরণে constructor-এর গুরুত্বপূর্ণ parameter-গুলো বাস্তব value দিয়ে দেখানো হয়েছে।
   - layout, style, callback এবং accessibility option-গুলো প্রয়োগসহ ব্যাখ্যা করা হয়েছে।
================================================================================
*/
