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
          title: const Text("CupertinoButton.filled"),
          backgroundColor: Colors.deepPurple,
          foregroundColor: Colors.white,
        ),
        body: Center(
          child: CupertinoButton.filled(
            onPressed: () {},
            onLongPress: () {},
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            minimumSize: const Size(44, 44),
            pressedOpacity: 0.7,
            borderRadius: BorderRadius.circular(12),
            alignment: Alignment.center,
            child: const Text('সংরক্ষণ করুন'),
          ),
        ),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: CupertinoButton.filled)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 CupertinoButton.filled ]

📌 CupertinoButton.filled-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - এই উইজেটটি শক্তিশালী ফিলড ব্যাকগ্রাউন্ডসহ iOS-স্টাইল এক্টিভ বাটন প্রদর্শন করে, প্রাথমিক কাজগুলোতে ফোকাস তৈরি করে।

2. প্যারামিটার ম্যাপিং:
   - কনস্ট্রাক্টরের গুরুত্বপূর্ণ প্যারামিটারগুলো সঠিকভাবে সেট করে UI-র ভিজ্যুয়াল ও আচরণগত স্টেট কন্ট্রোল করা হয়।
================================================================================
*/
