import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Slider.adaptive'),
          backgroundColor: Colors.deepPurple,
          foregroundColor: Colors.white,
        ),
        body: Center(
          child: Slider.adaptive(
            value: 0.6,
            onChanged: (value) {},
            min: 0,
            max: 1,
            divisions: 10,
            activeColor: Colors.deepPurple,
            thumbColor: Colors.deepPurpleAccent,
          ),
        ),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: Slider.adaptive)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 Slider.adaptive ]

📌 Slider.adaptive-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - এই উইজেটটি adaptive slider তৈরি করে, platform-ভিত্তিক স্লাইডার আচরণ ও ভিজ্যুয়াল স্টাইলকে স্বয়ংক্রিয়ভাবে মানিয়ে নেয়।

2. প্যারামিটার ম্যাপিং:
   - অ্যাডাপ্টিভ UI-তে platform, viewport, input, navigation, theme, ও interaction context অনুযায়ী widget-কে কনফিগার করতে হয়।
================================================================================
*/
