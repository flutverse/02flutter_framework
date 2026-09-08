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
          title: const Text("CupertinoAlertDialog"),
          backgroundColor: Colors.deepPurple,
          foregroundColor: Colors.white,
        ),
        body: Center(
          child: CupertinoAlertDialog(
            title: const Text('সতর্কতা'),
            content: const Text('সফটওয়্যার আপডেটের জন্য রিস্টার্ট দরকার।'),
            actions: <CupertinoDialogAction>[
              CupertinoDialogAction(
                onPressed: () {},
                child: const Text('পরবর্তীতে'),
              ),
              CupertinoDialogAction(
                isDefaultAction: true,
                onPressed: () {},
                child: const Text('এখনই'),
              ),
            ],
            scrollController: ScrollController(),
            actionScrollController: ScrollController(),
            insetAnimationDuration: const Duration(milliseconds: 220),
            insetAnimationCurve: Curves.easeInOut,
          ),
        ),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: CupertinoAlertDialog)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 CupertinoAlertDialog ]

📌 CupertinoAlertDialog-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - এই উইজেটটি iOS-স্টাইল সতর্কতা ডায়ালগ প্রদর্শন করে; গুরুত্বপূর্ণ সিদ্ধান্তের আগে ব্যবহারকারীকে স্পষ্ট ব্যাখ্যা দেয়।

2. প্যারামিটার ম্যাপিং:
   - কনস্ট্রাক্টরের গুরুত্বপূর্ণ প্যারামিটারগুলো সঠিকভাবে সেট করে UI-র ভিজ্যুয়াল ও আচরণগত স্টেট কন্ট্রোল করা হয়।
================================================================================
*/
