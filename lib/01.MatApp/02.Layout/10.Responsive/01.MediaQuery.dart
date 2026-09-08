// File: 01.MediaQuery.dart
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('01.MediaQuery Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Builder(
          builder: (context) {
            final size = MediaQuery.sizeOf(context);
            return Text(
              "${size.width.toStringAsFixed(0)} x ${size.height.toStringAsFixed(0)}",
            );
          },
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: MediaQuery)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 MediaQuery ]

📌 MediaQuery-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - screen size ও accessibility metrics পড়া।

2. প্যারামিটার ম্যাপিং:
   - constructor-এর layout, sizing, direction, child এবং callback parameter-গুলো বাস্তব value দিয়ে দেখানো হয়েছে।
================================================================================
*/
