// File: 02.CupertinoSlidingSegmentedControl.dart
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
          title: const Text('Sliding Segmented Control'),
          // 🏷️ backgroundColor: অ্যাপ বারের রঙ
          // 🔹 Default: ThemeData.primaryColor
          // 📋 All Options: [Color?, null]
          backgroundColor: CupertinoColors.systemBlue,
          // 🏷️ foregroundColor: আইকন ও টেক্সটের রঙ
          // 🔹 Default: null
          // 📋 All Options: [Color?, null]
          foregroundColor: Colors.white,
        ),
        body: Center(
          child: SizedBox(
            width: 300,
            child: CupertinoSlidingSegmentedControl<int>(
              // 🏷️ children: স্লাইডিং সেগমেন্টের বিকল্প ম্যাপ
              // 🔹 Default: required
              // 📋 All Options: [Map<int, Widget>]
              children: const <int, Widget>{
                0: Text('News'),
                1: Text('Trending'),
                2: Text('Saved'),
              },
              // 🏷️ groupValue: নির্বাচিত আইটেম
              // 🔹 Default: null
              // 📋 All Options: [int?, null]
              groupValue: 1,
              // 🏷️ onValueChanged: নতুন সেগমেন্ট নির্বাচন হলে কলব্যাক
              // 🔹 Default: required
              // 📋 All Options: [ValueChanged<int?>]
              onValueChanged: (value) {},
              // 🏷️ backgroundColor: মূল ব্যাকগ্রাউন্ড
              // 🔹 Default: CupertinoColors.tertiarySystemFill
              // 📋 All Options: [Color]
              backgroundColor: CupertinoColors.tertiarySystemFill,
              // 🏷️ thumbColor: নির্বাচিত স্লাইডিং অংশের রঙ
              // 🔹 Default: CupertinoDynamicColor
              // 📋 All Options: [Color]
              thumbColor: CupertinoColors.white,
              // 🏷️ padding: সেগমেন্টের অভ্যন্তরীণ স্পেসিং
              // 🔹 Default: EdgeInsets.symmetric(vertical: 2, horizontal: 3)
              // 📋 All Options: [EdgeInsetsGeometry]
              padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 3),
              // 🏷️ proportionalWidth: প্রতিটি সেগমেন্টের প্রস্থ proportional হবে কি না
              // 🔹 Default: false
              // 📋 All Options: [bool]
              proportionalWidth: false,
              // 🏷️ isMomentary: মুহূর্তেই রিটার্নিং লাইভ state থাকবে কি না
              // 🔹 Default: false
              // 📋 All Options: [bool]
              isMomentary: false,
            ),
          ),
        ),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: CupertinoSlidingSegmentedControl)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 CupertinoSlidingSegmentedControl ]

📌 CupertinoSlidingSegmentedControl-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - স্লাইডিং thumb সহ iOS-ধাঁচের tabbed selector তৈরি করে, যেখানে geselectিত گزینه sliding thumb-এর ভিতর সরে যায়।

2. প্যারামিটার ম্যাপিং:
   - children, groupValue, thumbColor, backgroundColor, padding, isMomentary, onValueChanged ব্যবহার করে indicator animation আর state transition সুন্দরভাবে তৈরি করা যায়।
================================================================================
*/
