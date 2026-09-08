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
          title: const Text("CupertinoContextMenu"),
          backgroundColor: Colors.deepPurple,
          foregroundColor: Colors.white,
        ),
        body: Center(
          child: CupertinoContextMenu.builder(
            actions: <Widget>[
              CupertinoContextMenuAction(
                onPressed: () {},
                child: const Text('শেয়ার করুন'),
              ),
              CupertinoContextMenuAction(
                isDestructiveAction: true,
                onPressed: () {},
                child: const Text('মুছে ফেলুন'),
              ),
            ],
            enableHapticFeedback: true,
            builder: (context, animation) {
              return ScaleTransition(
                scale: animation,
                child: Container(
                  width: 200,
                  height: 120,
                  decoration: BoxDecoration(
                    color: CupertinoColors.systemIndigo,
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: const Center(
                    child: Text(
                      'ক্লিক করে মেনু দেখুন',
                      style: TextStyle(color: CupertinoColors.white),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: CupertinoContextMenu)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 CupertinoContextMenu ]

📌 CupertinoContextMenu-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - এই উইজেটটি iOS-স্টাইল কনটেক্সট মেনু তৈরি করে, ব্যবহারকারীকে দ্রুত অতিরিক্ত অপশন ও কনটেক্সট-নির্ভর অ্যাকশন প্রদান করে।

2. প্যারামিটার ম্যাপিং:
   - কনস্ট্রাক্টরের গুরুত্বপূর্ণ প্যারামিটারগুলো সঠিকভাবে সেট করে UI-র ভিজ্যুয়াল ও আচরণগত স্টেট কন্ট্রোল করা হয়।
================================================================================
*/
