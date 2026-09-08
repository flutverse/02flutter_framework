// File: 03.RefreshIndicator.dart
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('03.RefreshIndicator Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: RefreshIndicator(
          // 🏷️ onRefresh: async refresh callback
          // 🔹 Default: required
          // 📋 All Options: [Future<void> Function()]
          onRefresh: () async {},
          // 🏷️ displacement: spinner offset
          // 🔹 Default: 40.0
          // 📋 All Options: [double]
          displacement: 48,
          // 🏷️ color: spinner color
          // 🔹 Default: accent
          // 📋 All Options: [Color বা null]
          color: Colors.deepPurple,
          // 🏷️ child: scrollable content
          // 🔹 Default: required
          // 📋 All Options: [Scrollable]
          child: ListView(
            children: const <Widget>[ListTile(title: Text('Pull down'))],
          ),
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: RefreshIndicator)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 RefreshIndicator ]

📌 RefreshIndicator-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - pull-to-refresh interaction দেখানো।

2. প্যারামিটার ম্যাপিং:
   - উদাহরণে constructor-এর গুরুত্বপূর্ণ parameter-গুলো বাস্তব value দিয়ে দেখানো হয়েছে।
   - layout, style, callback এবং accessibility option-গুলো প্রয়োগসহ ব্যাখ্যা করা হয়েছে।
================================================================================
*/
