// File: 01.CupertinoPageScaffold.dart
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
        title: const Text('CupertinoPageScaffold Practice'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: SizedBox(
          width: 360,
          height: 560,
          child: CupertinoPageScaffold(
            // 🏷️ navigationBar: iOS-ধাঁচের শীর্ষ নেভিগেশন বার তৈরি করে
            // 🔹 Default: null
            // 📋 All Options: [CupertinoNavigationBar?, null]
            navigationBar: const CupertinoNavigationBar(
              middle: Text('Profile'),
            ),
            // 🏷️ backgroundColor: পেজের পেছনের ব্যাকগ্রাউন্ড রঙ নির্ধারণ করে
            // 🔹 Default: null
            // 📋 All Options: [Color?, null]
            backgroundColor: CupertinoColors.systemGroupedBackground,
            // 🏷️ child: পেজের মূল কনটেন্ট widget tree
            // 🔹 Default: required
            // 📋 All Options: [Widget]
            child: SafeArea(
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    Icon(CupertinoIcons.person_crop_circle_fill, size: 72),
                    SizedBox(height: 12),
                    Text(
                      'Flutter iOS Layout',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'CupertinoPageScaffold ব্যবহার করে iOS-ধাঁচের পেজ তৈরি করা হয়েছে।',
                    ),
                  ],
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
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: CupertinoPageScaffold)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ AppBar ➔ Center ➔ SizedBox ➔ CupertinoPageScaffold

📌 CupertinoPageScaffold-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - iOS-স্টাইল পেজে topper navigation bar, background color, এবং content area একসাথে সংযুক্ত রাখে।

2. প্যারামিটার ম্যাপিং:
   - navigationBar পেজের শীর্ষ নেভিগেশন অংশ তৈরি করে, backgroundColor পেজের ব্যাকগ্রাউন্ড কন্ট্রোল করে এবং child পুরো কনটেন্ট বডি রেন্ডার করে।
================================================================================
*/
