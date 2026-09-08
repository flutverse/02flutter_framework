// File: 05.TextDecorStyle.dart
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('05.TextDecorStyle Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Text(
          "Typography sample",
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.w700,
            fontStyle: FontStyle.italic,
            decoration: TextDecoration.underline,
            decorationStyle: TextDecorationStyle.wavy,
            color: Colors.deepPurple,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: Text)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 Text ]

📌 Text-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - TextStyle ও font/decoration/overflow option দিয়ে typography সাজানো।

2. প্যারামিটার ম্যাপিং:
   - উদাহরণে বিষয়টির গুরুত্বপূর্ণ constructor বা rendering option-গুলো বাস্তব value দিয়ে দেখানো হয়েছে।
   - visual style, painting, layout এবং accessibility-এর সম্পর্ক ব্যাখ্যা করা হয়েছে।
================================================================================
*/
