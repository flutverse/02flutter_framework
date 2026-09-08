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
          title: const Text("showCupertinoModalPopup"),
          backgroundColor: Colors.deepPurple,
          foregroundColor: Colors.white,
        ),
        body: Center(
          child: CupertinoButton(
            color: CupertinoColors.systemTeal,
            child: const Text('মডাল পপআপ'),
            onPressed: () {
              showCupertinoModalPopup(
                context: context,
                builder: (context) => CupertinoActionSheet(
                  title: const Text('একটি বিকল্প বেছে নিন'),
                  message: const Text('কোনো ক্রিয়া চালাতে চান?'),
                  actions: <CupertinoActionSheetAction>[
                    CupertinoActionSheetAction(
                      child: const Text('সেভ করুন'),
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                    CupertinoActionSheetAction(
                      child: const Text('হালনাগাদ'),
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                  ],
                  cancelButton: CupertinoActionSheetAction(
                    child: const Text('বাতিল'),
                    isDefaultAction: true,
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ),
                barrierDismissible: true,
                semanticsDismissible: true,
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
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: showCupertinoModalPopup)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 showCupertinoModalPopup ]

📌 showCupertinoModalPopup-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - এই ফাংশনটি iOS-স্টাইল modal popup/ActionSheet খোলে, ব্যবহারকারীকে বিকল্প অপশন নির্বাচন করতে সাহায্য করে।

2. প্যারামিটার ম্যাপিং:
   - কনস্ট্রাক্টরের গুরুত্বপূর্ণ প্যারামিটারগুলো সঠিকভাবে সেট করে UI-র ভিজ্যুয়াল ও আচরণগত স্টেট কন্ট্রোল করা হয়।
================================================================================
*/
