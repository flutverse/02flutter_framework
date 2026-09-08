// File: 04.RangeSlider.dart
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('04.RangeSlider Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: RangeSlider(
          values: const RangeValues(0.2, 0.8),
          min: 0,
          max: 1,
          divisions: 10,
          labels: const RangeLabels('20%', '80%'),
          activeColor: Colors.deepPurple,
          onChanged: (values) {},
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: RangeSlider)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 RangeSlider ]

📌 RangeSlider-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - একটি numeric range নির্বাচন করা।
2. প্যারামিটার ম্যাপিং:
   - selection state, callback, value ও accessibility parameter বাস্তব উদাহরণে দেখানো হয়েছে।
================================================================================
*/
