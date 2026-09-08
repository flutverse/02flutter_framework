// File: 01.CupertinoSegmentedControl.dart
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});

  @override
  Widget build(BuildContext context) {
    const selectedValue = 'Week';

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          // 🏷️ title: অ্যাপ বারের শিরোনাম
          // 🔹 Default: null
          // 📋 All Options: [Widget?, null]
          title: const Text('CupertinoSegmentedControl'),
          // 🏷️ backgroundColor: অ্যাপ বারের রঙ
          // 🔹 Default: ThemeData.primaryColor
          // 📋 All Options: [Color?, null]
          backgroundColor: CupertinoColors.systemPurple,
          // 🏷️ foregroundColor: আইকন ও টেক্সটের রঙ
          // 🔹 Default: null
          // 📋 All Options: [Color?, null]
          foregroundColor: Colors.white,
        ),
        body: Center(
          child: SizedBox(
            width: 320,
            child: CupertinoSegmentedControl<String>(
              // 🏷️ children: সেগমেন্টের মান-উইজেট ম্যাপ
              // 🔹 Default: required
              // 📋 All Options: [Map<String, Widget>]
              children: const <String, Widget>{
                'Day': Text('Day'),
                'Week': Text('Week'),
                'Month': Text('Month'),
              },
              // 🏷️ groupValue: নির্বাচিত সেগমেন্ট
              // 🔹 Default: null
              // 📋 All Options: [String?, null]
              groupValue: selectedValue,
              // 🏷️ onValueChanged: সেগমেন্ট ক্লিক হলে কলব্যাক
              // 🔹 Default: required
              // 📋 All Options: [ValueChanged<String>]
              onValueChanged: (value) {},
              // 🏷️ selectedColor: নির্বাচিত সেগমেন্টের ব্যাকগ্রাউন্ড
              // 🔹 Default: CupertinoTheme.primaryColor
              // 📋 All Options: [Color?, null]
              selectedColor: CupertinoColors.systemPurple,
              // 🏷️ unselectedColor: অ-নির্বাচিত সেগমেন্টের ব্যাকগ্রাউন্ড
              // 🔹 Default: CupertinoTheme.primaryContrastingColor
              // 📋 All Options: [Color?, null]
              unselectedColor: CupertinoColors.white,
              // 🏷️ borderColor: সেগমেন্ট বর্ডারের রঙ
              // 🔹 Default: CupertinoTheme.primaryColor
              // 📋 All Options: [Color?, null]
              borderColor: CupertinoColors.systemPurple,
              // 🏷️ padding: সেগমেন্টের অভ্যন্তরীণ স্পেসিং
              // 🔹 Default: EdgeInsets.symmetric(horizontal: 16.0)
              // 📋 All Options: [EdgeInsetsGeometry?, null]
              padding: const EdgeInsets.symmetric(horizontal: 8),
              // 🏷️ disabledChildren: নিষ্ক্রিয় সেগমেন্টের সেট
              // 🔹 Default: const <Never>{}
              // 📋 All Options: [Set<T>]
              disabledChildren: const <String>{},
            ),
          ),
        ),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: CupertinoSegmentedControl)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 CupertinoSegmentedControl ]

📌 CupertinoSegmentedControl-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - একাধিক mutually exclusive বিকল্পকে compact iOS-style tab/segment হিসাবে উপস্থাপন করে।

2. প্যারামিটার ম্যাপিং:
   - children, groupValue, selectedColor, unselectedColor, borderColor, onValueChanged ইত্যাদি দিয়ে সেগমেন্টের state ও appearance কন্ট্রোল করা হয়।
================================================================================
*/
