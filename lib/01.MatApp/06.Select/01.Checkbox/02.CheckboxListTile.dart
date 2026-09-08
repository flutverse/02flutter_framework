// File: 02.CheckboxListTile.dart
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('02.CheckboxListTile Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: CheckboxListTile(
          value: true,
          onChanged: (value) {},
          title: const Text('Accept terms'),
          subtitle: const Text('Selection with label'),
          secondary: const Icon(Icons.check_circle),
          controlAffinity: ListTileControlAffinity.leading,
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: CheckboxListTile)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 CheckboxListTile ]

📌 CheckboxListTile-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - label ও secondary content সহ checkbox row তৈরি করা.
2. প্যারামিটার ম্যাপিং:
   - selection state, callback, value ও accessibility parameter বাস্তব উদাহরণে দেখানো হয়েছে।
================================================================================
*/
