// File: 02.Column.dart
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('02.Column Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          textDirection: TextDirection.ltr,
          verticalDirection: VerticalDirection.down,
          children: const [
            Text("Column"),
            Icon(Icons.view_column),
            Text("Children"),
          ],
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: Column)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 Column ]

📌 Column-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - vertical axis-এ child সাজানো।

2. প্যারামিটার ম্যাপিং:
   - constructor-এর layout, sizing, direction, child এবং callback parameter-গুলো বাস্তব value দিয়ে দেখানো হয়েছে।
================================================================================
*/
