// File: 04.SegmentedButton.dart
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('04.SegmentedButton Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: SegmentedButton<String>(
          segments: const [
            ButtonSegment(value: 'day', label: Text('Day')),
            ButtonSegment(value: 'week', label: Text('Week')),
          ],
          selected: const {'day'},
          onSelectionChanged: (value) {},
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: SegmentedButton<String>)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 SegmentedButton<String> ]

📌 SegmentedButton<String>-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - mutually exclusive segmented selection নেওয়া।

2. প্যারামিটার ম্যাপিং:
   - constructor-এর গুরুত্বপূর্ণ input, state, validation, callback ও accessibility parameter বাস্তব value দিয়ে দেখানো হয়েছে।
================================================================================
*/
