// File: 01.CupertinoNavigationBar.dart
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('CupertinoNavigationBar Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: SizedBox(
          width: 360,
          height: 640,
          child: CupertinoPageScaffold(
            // 🏷️ navigationBar: iOS-ধাঁচের শীর্ষ নেভিগেশন বার তৈরি করে
            // 🔹 Default: null
            // 📋 All Options: [CupertinoNavigationBar?, null]
            navigationBar: CupertinoNavigationBar(
              // 🏷️ leading: বাম দিকে ছোট action widget
              // 🔹 Default: null
              // 📋 All Options: [Widget?, null]
              leading: CupertinoButton(
                padding: EdgeInsets.zero,
                onPressed: () {},
                child: const Icon(CupertinoIcons.back),
              ),
              // 🏷️ middle: মাঝের শিরোনাম
              // 🔹 Default: null
              // 📋 All Options: [Widget?, null]
              middle: const Text('Inbox'),
              // 🏷️ trailing: ডান পাশে action widget
              // 🔹 Default: null
              // 📋 All Options: [Widget?, null]
              trailing: CupertinoButton(
                padding: EdgeInsets.zero,
                onPressed: () {},
                child: const Icon(CupertinoIcons.plus_app),
              ),
              // 🏷️ backgroundColor: navigation bar background
              // 🔹 Default: Color(0x00FFFFFF)
              // 📋 All Options: [Color?, Color(0xAARRGGBB)]
              backgroundColor: CupertinoColors.systemGroupedBackground
                  .withValues(alpha: 0.95),
              // 🏷️ border: বর্ডার স্টাইল
              // 🔹 Default: Border(bottom: BorderSide(...))
              // 📋 All Options: [Border?, null]
              border: const Border(
                bottom: BorderSide(
                  color: CupertinoColors.systemGrey4,
                  width: 0.5,
                ),
              ),
            ),
            child: const SafeArea(
              child: Center(
                child: Text(
                  'Navigation bar with actions',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
                ),
              ),
            ),
          ),
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: CupertinoNavigationBar)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ AppBar ➔ Center ➔ SizedBox ➔ CupertinoPageScaffold ➔ CupertinoNavigationBar

📌 CupertinoNavigationBar-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - iOS-ধাঁচের শীর্ষ নেভিগেশন বার তৈরি করে যেখানে leading, middle, trailing action থাকে।

2. প্যারামিটার ম্যাপিং:
   - leading বাম দিকের action, middle প্রধান শিরোনাম, trailing ডান দিকের action, এবং backgroundColor/ border বারটির ভিজ্যুয়াল স্টাইল কন্ট্রোল করে।
================================================================================
*/
