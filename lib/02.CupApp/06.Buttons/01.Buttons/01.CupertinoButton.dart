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
          title: const Text("CupertinoButton"),
          backgroundColor: Colors.deepPurple,
          foregroundColor: Colors.white,
        ),
        body: Center(
          child: CupertinoButton(
            onPressed: () {},
            onLongPress: () {},
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
            color: CupertinoColors.systemBlue,
            disabledColor: CupertinoColors.systemGrey3,
            minimumSize: const Size(44, 44),
            pressedOpacity: 0.6,
            borderRadius: BorderRadius.circular(12),
            alignment: Alignment.center,
            child: const Text('প্রকাশ করুন'),
          ),
        ),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: CupertinoButton)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 CupertinoButton ]

📌 CupertinoButton-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - এই উইজেটটি iOS-স্টাইল বাটন তৈরি করে; ব্যবহারকারীকে ক্লিকযোগ্য, পরিষ্কার ও ইন্টারঅ্যাকটিভ কন্ট্রোল দেয়।

2. প্যারামিটার ম্যাপিং:
   - কনস্ট্রাক্টরের গুরুত্বপূর্ণ প্যারামিটারগুলো সঠিকভাবে সেট করে UI-র ভিজ্যুয়াল ও আচরণগত স্টেট কন্ট্রোল করা হয়।
================================================================================
*/
