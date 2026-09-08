import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Builder(
        builder: (context) {
          return Scaffold(
            appBar: AppBar(
              title: const Text("CupertinoPageRoute"),
              backgroundColor: Colors.deepPurple,
              foregroundColor: Colors.white,
            ),
            body: Center(
              child: CupertinoButton(
                color: CupertinoColors.systemBlue,
                onPressed: () {
                  Navigator.of(context).push(
                    CupertinoPageRoute<void>(
                      title: 'দ্বিতীয় পেজ',
                      settings: const RouteSettings(name: '/details'),
                      builder: (context) => Scaffold(
                        appBar: AppBar(title: const Text('সেকেন্ড পেজ')),
                        body: const Center(child: Text('CupertinoPageRoute example')),
                      ),
                    ),
                  );
                },
                child: const Text('Open route'),
              ),
            ),
          );
        },
      ),
    );
  }
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: CupertinoPageRoute)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 CupertinoPageRoute ]

📌 CupertinoPageRoute-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - এই রুট/রুট-ভিত্তিক উইজেটটি iOS-স্টাইল পেজ নেভিগেশন তৈরি করে, নতুন স্ক্রিনের মধ্যে সঠিক context ও lifecycle সংরক্ষণ করে।

2. প্যারামিটার ম্যাপিং:
   - কনস্ট্রাক্টরের গুরুত্বপূর্ণ প্যারামিটারগুলো সঠিকভাবে সেট করে UI-র ভিজ্যুয়াল ও আচরণগত স্টেট কন্ট্রোল করা হয়।
================================================================================
*/
