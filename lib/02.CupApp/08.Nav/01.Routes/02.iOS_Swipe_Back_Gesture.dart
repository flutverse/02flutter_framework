import 'package:flutter/cupertino.dart';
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
          title: const Text("iOS Swipe Back Gesture"),
          backgroundColor: Colors.deepPurple,
          foregroundColor: Colors.white,
        ),
        body: Center(
          child: GestureDetector(
            onTap: () {
              Navigator.of(context).push(
                CupertinoPageRoute<void>(
                  builder: (context) => Scaffold(
                    appBar: AppBar(title: const Text('দ্বিতীয় স্ক্রিন')),
                    body: const Center(
                      child: Text('সুইপ ব্যাক জেসচার সক্রিয়'),
                    ),
                  ),
                ),
              );
            },
            child: Container(
              width: 220,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: CupertinoColors.systemBlue,
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Text(
                'নতুন পেজে যান',
                textAlign: TextAlign.center,
                style: TextStyle(color: CupertinoColors.white),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: iOS Swipe Back Gesture)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 iOS Swipe Back Gesture ]

📌 iOS Swipe Back Gesture-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - এই উদাহরণটি iOS-স্টাইল swipe-back নেভিগেশনকে কারিগরিভাবে বুঝায়; ব্যবহারকারীর স্বাভাবিক iPhone অভিজ্ঞতা অনুকরণ করে।

2. প্যারামিটার ম্যাপিং:
   - কনস্ট্রাক্টরের গুরুত্বপূর্ণ প্যারামিটারগুলো সঠিকভাবে সেট করে UI-র ভিজ্যুয়াল ও আচরণগত স্টেট কন্ট্রোল করা হয়।
================================================================================
*/
