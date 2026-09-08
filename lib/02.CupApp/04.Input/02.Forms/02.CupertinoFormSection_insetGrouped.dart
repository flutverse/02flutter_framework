// File: 02.CupertinoFormSection_insetGrouped.dart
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
          title: const Text('Inset Grouped Form'),
          // 🏷️ backgroundColor: অ্যাপ বারের রঙ
          // 🔹 Default: ThemeData.primaryColor
          // 📋 All Options: [Color?, null]
          backgroundColor: CupertinoColors.systemPurple,
          // 🏷️ foregroundColor: টেক্সট ও আইকনের রঙ
          // 🔹 Default: null
          // 📋 All Options: [Color?, null]
          foregroundColor: Colors.white,
        ),
        body: SafeArea(
          child: ListView(
            padding: const EdgeInsets.all(10),
            children: <Widget>[
              CupertinoFormSection.insetGrouped(
                // 🏷️ header: সেকশন শিরোনাম
                // 🔹 Default: null
                // 📋 All Options: [Widget?, null]
                header: const Text('Account Settings'),
                // 🏷️ footer: বর্ণনামূলক ফুটার
                // 🔹 Default: null
                // 📋 All Options: [Widget?, null]
                footer: const Text(
                  'Security tips are shown here for better privacy.',
                ),
                // 🏷️ margin: সেকশন চারপাশে শূন্যস্থান
                // 🔹 Default: standard iOS inset margin
                // 📋 All Options: [EdgeInsetsGeometry]
                margin: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 10,
                ),
                // 🏷️ backgroundColor: সেকশন ব্যাকগ্রাউন্ড
                // 🔹 Default: CupertinoColors.systemGroupedBackground
                // 📋 All Options: [Color]
                backgroundColor: CupertinoColors.systemGroupedBackground,
                // 🏷️ clipBehavior: সেকশন অবজেক্টের ক্লিপিং
                // 🔹 Default: Clip.none
                // 📋 All Options: [Clip]
                clipBehavior: Clip.none,
                // 🏷️ children: রো লিস্ট
                // 🔹 Default: required
                // 📋 All Options: [List<Widget>]
                children: <Widget>[
                  CupertinoFormRow(
                    prefix: const Text('Status'),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 12,
                    ),
                    child: const Text('Verified'),
                  ),
                  CupertinoFormRow(
                    prefix: const Text('Two-step'),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 12,
                    ),
                    child: const Text('Enabled'),
                  ),
                  CupertinoFormRow(
                    prefix: const Text('Language'),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 12,
                    ),
                    child: const Text('English'),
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
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: CupertinoFormSection.insetGrouped)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 CupertinoFormSection.insetGrouped ]

📌 CupertinoFormSection.insetGrouped-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - iOS ইনসেট-গ্রুপড ফর্ম সেকশন তৈরি করে, যেখানে rounded container স্টাইল ও padding-সহ form data বেশি premiumভাবে উপস্থাপন করা হয়।

2. প্যারামিটার ম্যাপিং:
   - insetGrouped, margin, header, footer, children আর backgroundColor ব্যবহার করে rounded, readable, mobile-native form layout তৈরি করা হয়।
================================================================================
*/
