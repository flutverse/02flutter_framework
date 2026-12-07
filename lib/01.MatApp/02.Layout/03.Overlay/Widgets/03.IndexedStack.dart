// File: 03.IndexedStack.dart
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('03.IndexedStack Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: IndexedStack(
          index: 1,
          alignment: Alignment.center,
          sizing: StackFit.loose,
          children: const [
            Text("First"),
            Icon(Icons.check, size: 64),
            Text("Third"),
          ],
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: IndexedStack)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 IndexedStack ]

📌 IndexedStack-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - একাধিক child-এর মধ্যে একটি visible রেখে state ধরে রাখা।

2. প্যারামিটার ম্যাপিং:
   - constructor-এর layout, sizing, direction, child এবং callback parameter-গুলো বাস্তব value দিয়ে দেখানো হয়েছে।
================================================================================
*/
