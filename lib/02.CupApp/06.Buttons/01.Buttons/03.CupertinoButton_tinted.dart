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
          title: const Text("CupertinoButton.tinted"),
          backgroundColor: Colors.deepPurple,
          foregroundColor: Colors.white,
        ),
        body: Center(
          child: CupertinoButton.tinted(
            child: const Text('টিন্টেড'),
            onPressed: () {},
            onLongPress: () {},
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
            minSize: 44,
            pressedOpacity: 0.75,
            borderRadius: BorderRadius.circular(14),
            alignment: Alignment.center,
          ),
        ),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: CupertinoButton.tinted)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 CupertinoButton.tinted ]

📌 CupertinoButton.tinted-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - এই উইজেটটি iOS-স্টাইল টিন্টেড ব্যাকগ্রাউন্ড প্রদর্শন করে, ব্র্যান্ড কনট্রাস্ট ও অ্যাকশন ভিজ্যুয়াল গুরুত্ব বাড়ায়।

2. প্যারামিটার ম্যাপিং:
   - কনস্ট্রাক্টরের গুরুত্বপূর্ণ প্যারামিটারগুলো সঠিকভাবে সেট করে UI-র ভিজ্যুয়াল ও আচরণগত স্টেট কন্ট্রোল করা হয়।
================================================================================
*/
