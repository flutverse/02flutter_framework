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
          title: const Text("CupertinoActionSheet"),
          backgroundColor: Colors.deepPurple,
          foregroundColor: Colors.white,
        ),
        body: Center(
          child: CupertinoActionSheet(
            title: const Text('দাবি নির্বাচন'),
            message: const Text('আপনি কোন অপশনটি বেছে নিতে চান?'),
            actions: <CupertinoActionSheetAction>[
              CupertinoActionSheetAction(
                onPressed: () {},
                child: const Text('সম্পাদনা'),
              ),
              CupertinoActionSheetAction(
                onPressed: () {},
                isDestructiveAction: true,
                child: const Text('পূর্বাবস্থা'),
              ),
            ],
            cancelButton: CupertinoActionSheetAction(
              onPressed: () {},
              child: const Text('বাতিল'),
            ),
          ),
        ),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: CupertinoActionSheet)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 CupertinoActionSheet ]

📌 CupertinoActionSheet-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - এই উইজেটটি iOS-স্টাইল অ্যাকশন শীট প্রদর্শন করে, ব্যবহারকারীকে একটি সেটের মধ্যে ঐচ্ছিক এক্টিভিটি চিহ্নিত করতে সাহায্য করে।

2. প্যারামিটার ম্যাপিং:
   - কনস্ট্রাক্টরের গুরুত্বপূর্ণ প্যারামিটারগুলো সঠিকভাবে সেট করে UI-র ভিজ্যুয়াল ও আচরণগত স্টেট কন্ট্রোল করা হয়।
================================================================================
*/
