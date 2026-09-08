// File: 01.CupertinoFormSection.dart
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
          // 🏷️ title: অ্যাপ বারের শিরোনাম
          // 🔹 Default: null
          // 📋 All Options: [Widget?, null]
          title: const Text('CupertinoFormSection Practice'),
          // 🏷️ backgroundColor: অ্যাপ বারের ব্যাকগ্রাউন্ড রঙ
          // 🔹 Default: ThemeData.primaryColor
          // 📋 All Options: [Color?, null]
          backgroundColor: CupertinoColors.systemBlue,
          // 🏷️ foregroundColor: আইকন ও টেক্সটের রঙ
          // 🔹 Default: null
          // 📋 All Options: [Color?, null]
          foregroundColor: Colors.white,
        ),
        body: SafeArea(
          child: ListView(
            padding: const EdgeInsets.symmetric(vertical: 20),
            children: <Widget>[
              CupertinoFormSection(
                // 🏷️ header: সেকশন শিরোনাম
                // 🔹 Default: null
                // 📋 All Options: [Widget?, null]
                header: const Text('Profile'),
                // 🏷️ footer: সেকশন ফুটার
                // 🔹 Default: null
                // 📋 All Options: [Widget?, null]
                footer: const Text('Your account information is kept private.'),
                // 🏷️ margin: সেকশন চারপাশের স্পেসিং
                // 🔹 Default: EdgeInsets.zero
                // 📋 All Options: [EdgeInsetsGeometry]
                margin: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                // 🏷️ backgroundColor: সেকশন পটভূমির রঙ
                // 🔹 Default: CupertinoColors.systemGroupedBackground
                // 📋 All Options: [Color]
                backgroundColor: CupertinoColors.systemGroupedBackground,
                // 🏷️ clipBehavior: সেকশনের ক্লিপিং আচরণ
                // 🔹 Default: Clip.none
                // 📋 All Options: [Clip]
                clipBehavior: Clip.none,
                // 🏷️ children: সেকশনের মূল রো/উইজেট লিস্ট
                // 🔹 Default: required
                // 📋 All Options: [List<Widget>]
                children: <Widget>[
                  CupertinoFormRow(
                    prefix: const Text('Name'),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 12,
                    ),
                    child: const Text('Rafi Karim'),
                  ),
                  CupertinoFormRow(
                    prefix: const Text('Email'),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 12,
                    ),
                    child: const Text('rafi@example.com'),
                  ),
                  CupertinoFormRow(
                    prefix: const Text('Phone'),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 12,
                    ),
                    child: const Text('+880 1700 000000'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: CupertinoFormSection)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 CupertinoFormSection ]

📌 CupertinoFormSection-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - iOS-ধাঁচের ফর্মের সেকশন তৈরি করে, যেখানে একাধিক row-কে একটি আনুষ্ঠানিক, ন্যারেটিভ form-like ব্লকে সাজানো হয়।

2. প্যারামিটার ম্যাপিং:
   - header, footer, margin, backgroundColor, children ইত্যাদি ব্যবহার করে পুরো form section-এর ভিজ্যুয়াল hierarchy এবং spacing কন্ট্রোল করা হয়।
================================================================================
*/
