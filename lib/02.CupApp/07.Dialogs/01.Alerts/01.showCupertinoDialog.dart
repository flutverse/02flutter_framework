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
          title: const Text("showCupertinoDialog"),
          backgroundColor: Colors.deepPurple,
          foregroundColor: Colors.white,
        ),
        body: Center(
          child: CupertinoButton(
            color: CupertinoColors.systemBlue,
            child: const Text('ডায়ালগ দেখুন'),
            onPressed: () {
              showCupertinoDialog(
                context: context,
                barrierDismissible: true,
                builder: (context) => CupertinoAlertDialog(
                  title: const Text('অভিজ্ঞতা নিশ্চিত করুন'),
                  content: const Text('আপনি কি এই কাজটি সম্পন্ন করতে চান?'),
                  actions: <CupertinoDialogAction>[
                    CupertinoDialogAction(
                      child: const Text('বাতিল'),
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                    CupertinoDialogAction(
                      child: const Text('ঠিক আছে'),
                      isDefaultAction: true,
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                  ],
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
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: showCupertinoDialog)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 showCupertinoDialog ]

📌 showCupertinoDialog-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - এই ফাংশনটি iOS-স্টাইল কাস্টম ডায়ালগ শো করে, ব্যবহারকারীর সিদ্ধান্ত গ্রহণ ও কনফার্মেশন জোরদার করে।

2. প্যারামিটার ম্যাপিং:
   - কনস্ট্রাক্টরের গুরুত্বপূর্ণ প্যারামিটারগুলো সঠিকভাবে সেট করে UI-র ভিজ্যুয়াল ও আচরণগত স্টেট কন্ট্রোল করা হয়।
================================================================================
*/
