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
          title: const Text("CupertinoDialogAction"),
          backgroundColor: Colors.deepPurple,
          foregroundColor: Colors.white,
        ),
        body: Center(
          child: CupertinoDialogAction(
            onPressed: () {},
            isDefaultAction: true,
            isDestructiveAction: false,
            textStyle: const TextStyle(fontWeight: FontWeight.w600),
            child: const Text('এখানে যান'),
          ),
        ),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: CupertinoDialogAction)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 CupertinoDialogAction ]

📌 CupertinoDialogAction-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - এই উইজেটটি iOS-স্টাইল ডায়ালগের প্রতিটি বিশিষ্ট ক্রিয়াবোধক বাটন নির্মাণ করে, সিদ্ধান্ত গ্রহণকে সহজ করে।

2. প্যারামিটার ম্যাপিং:
   - কনস্ট্রাক্টরের গুরুত্বপূর্ণ প্যারামিটারগুলো সঠিকভাবে সেট করে UI-র ভিজ্যুয়াল ও আচরণগত স্টেট কন্ট্রোল করা হয়।
================================================================================
*/
