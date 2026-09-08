// File: 02.BoxShadow.dart
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('02.BoxShadow Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: DecoratedBox(
          decoration: const BoxDecoration(
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.black38,
                blurRadius: 14,
                offset: Offset(4, 6),
              ),
            ],
          ),
          child: const Padding(
            padding: EdgeInsets.all(32),
            child: Text("Shadow"),
          ),
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: DecoratedBox)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 DecoratedBox ]

📌 DecoratedBox-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - Shadow ও BoxShadow দিয়ে depth effect তৈরি করা।

2. প্যারামিটার ম্যাপিং:
   - উদাহরণে বিষয়টির গুরুত্বপূর্ণ constructor বা rendering option-গুলো বাস্তব value দিয়ে দেখানো হয়েছে।
   - visual style, painting, layout এবং accessibility-এর সম্পর্ক ব্যাখ্যা করা হয়েছে।
================================================================================
*/
