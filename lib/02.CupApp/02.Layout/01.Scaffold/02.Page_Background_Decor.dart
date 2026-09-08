// File: 02.Page_Background_Decor.dart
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
        title: const Text('Page Background Decor'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: SizedBox(
          width: 380,
          height: 620,
          child: CupertinoPageScaffold(
            // 🏷️ navigationBar: শীর্ষ নেভিগেশন মডিউল সেট করে
            // 🔹 Default: null
            // 📋 All Options: [CupertinoNavigationBar?, null]
            navigationBar: const CupertinoNavigationBar(middle: Text('Decor')),
            // 🏷️ backgroundColor: পেজের মূল ব্যাকগ্রাউন্ড রঙ সেট করে
            // 🔹 Default: null
            // 📋 All Options: [Color?, null]
            backgroundColor: CupertinoColors.systemGroupedBackground,
            // 🏷️ child: page body render logic
            // 🔹 Default: required
            // 📋 All Options: [Widget]
            child: SafeArea(
              child: DecoratedBox(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Color(0xFF8EC5FC), Color(0xFFE0C3FC)],
                  ),
                ),
                child: Center(
                  child: Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: CupertinoColors.white.withValues(alpha: 0.75),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(CupertinoIcons.paintbrush_fill, size: 52),
                        SizedBox(height: 12),
                        Text(
                          'Gradient page background',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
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
   - iOS-ধাঁচে পেজ ব্যাকগ্রাউন্ড, নেভিগেশন বার, এবং কনটেন্টকে সুন্দরভাবে সাজানোর উপযোগী ফ্রেম তৈরি করে।

2. প্যারামিটার ম্যাপিং:
   - navigationBar শীর্ষ অংশ, backgroundColor সম্পূর্ণ পেজের ভিজ্যুয়াল রঙ, আর child কনটেন্ট ভেতরের ডেকোরেটিভ লেআউটকে কন্ট্রোল করে।
================================================================================
*/
