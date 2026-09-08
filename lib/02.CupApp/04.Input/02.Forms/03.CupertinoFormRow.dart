// File: 03.CupertinoFormRow.dart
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
          title: const Text('CupertinoFormRow Practice'),
          // 🏷️ backgroundColor: অ্যাপ বারের রঙ
          // 🔹 Default: ThemeData.primaryColor
          // 📋 All Options: [Color?, null]
          backgroundColor: CupertinoColors.systemOrange,
          // 🏷️ foregroundColor: আইকন ও টেক্সটের রঙ
          // 🔹 Default: null
          // 📋 All Options: [Color?, null]
          foregroundColor: Colors.white,
        ),
        body: Center(
          child: Container(
            width: 360,
            padding: const EdgeInsets.all(20),
            child: CupertinoFormSection(
              header: const Text('Security'),
              children: <Widget>[
                CupertinoFormRow(
                  // 🏷️ prefix: রো-এর বাম পাশের লেবেল
                  // 🔹 Default: null
                  // 📋 All Options: [Widget?, null]
                  prefix: const Text('Password'),
                  // 🏷️ padding: রো-এর ভিতরের স্পেসিং
                  // 🔹 Default: standard iOS padding
                  // 📋 All Options: [EdgeInsetsGeometry?, null]
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 12,
                  ),
                  // 🏷️ helper: রো-এর নিচে সহায়ক টেক্সট
                  // 🔹 Default: null
                  // 📋 All Options: [Widget?, null]
                  helper: const Text('Use at least 8 characters.'),
                  // 🏷️ error: রো-এর নিচে এরর টেক্সট
                  // 🔹 Default: null
                  // 📋 All Options: [Widget?, null]
                  error: const Text('Password is too short.'),
                  // 🏷️ child: রো-এর ডান পাশে মূল উইজেট
                  // 🔹 Default: required
                  // 📋 All Options: [Widget]
                  child: const Text(
                    '••••••••',
                    style: TextStyle(
                      color: CupertinoColors.label,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: CupertinoFormRow)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 CupertinoFormRow ]

📌 CupertinoFormRow-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - iOS ফর্মের ছোট্ট split row তৈরি করে, যেখানে prefix label, মূল value, helper ও error message একসাথে সুন্দরভাবে সাজানো হয়।

2. প্যারামিটার ম্যাপিং:
   - prefix, child, helper, error, padding ব্যবহার করে row-এ তথ্য, এরর ও সহায়ক নির্দেশনা readable এবং structuredভাবে দেখানো হয়।
================================================================================
*/
