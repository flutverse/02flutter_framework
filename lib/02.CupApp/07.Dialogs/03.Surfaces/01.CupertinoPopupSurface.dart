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
          title: const Text("CupertinoPopupSurface"),
          backgroundColor: Colors.deepPurple,
          foregroundColor: Colors.white,
        ),
        body: Center(
          child: CupertinoPopupSurface(
            isSurfacePainted: true,
            child: Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: CupertinoColors.systemBackground,
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Column(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  Icon(CupertinoIcons.check_mark_circled_solid, size: 32),
                  SizedBox(height: 12),
                  Text('পপআপ সাফল্য'),
                ],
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
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: CupertinoPopupSurface)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 CupertinoPopupSurface ]

📌 CupertinoPopupSurface-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - এই উইজেটটি iOS-স্টাইল popup surface তৈরি করে, মডাল কনটেন্টের জন্য একটি সুন্দর, স্তরিত ও স্পষ্ট ভিজ্যুয়াল জোন তৈরি করে।

2. প্যারামিটার ম্যাপিং:
   - কনস্ট্রাক্টরের গুরুত্বপূর্ণ প্যারামিটারগুলো সঠিকভাবে সেট করে UI-র ভিজ্যুয়াল ও আচরণগত স্টেট কন্ট্রোল করা হয়।
================================================================================
*/
