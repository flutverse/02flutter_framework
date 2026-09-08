// File: 01.CupertinoSwitch.dart
import 'package:flutter/cupertino.dart';
import 'package:flutter/gestures.dart';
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
          title: const Text('CupertinoSwitch Practice'),
          // 🏷️ backgroundColor: অ্যাপ বারের ব্যাকগ্রাউন্ড রঙ
          // 🔹 Default: ThemeData.primaryColor
          // 📋 All Options: [Color?, null]
          backgroundColor: CupertinoColors.systemGreen,
          // 🏷️ foregroundColor: বারের আইকন/টেক্সট রঙ
          // 🔹 Default: null
          // 📋 All Options: [Color?, null]
          foregroundColor: Colors.white,
        ),
        body: Center(
          child: CupertinoSwitch(
            // 🏷️ value: স্যুইচ অন/অফ অবস্থা
            // 🔹 Default: required
            // 📋 All Options: [bool]
            value: true,
            // 🏷️ onChanged: স্যুইচ টগল হলে কলব্যাক
            // 🔹 Default: required
            // 📋 All Options: [ValueChanged<bool>]
            onChanged: (value) {},
            // 🏷️ activeTrackColor: অন অবস্থায় ট্র্যাক রঙ
            // 🔹 Default: CupertinoTheme.primaryColor
            // 📋 All Options: [Color?, null]
            activeTrackColor: CupertinoColors.systemGreen,
            // 🏷️ inactiveTrackColor: অফ অবস্থায় ট্র্যাক রঙ
            // 🔹 Default: CupertinoColors.secondarySystemFill
            // 📋 All Options: [Color?, null]
            inactiveTrackColor: CupertinoColors.secondarySystemFill,
            // 🏷️ thumbColor: থাম্ব রঙ
            // 🔹 Default: CupertinoColors.white
            // 📋 All Options: [Color?, null]
            thumbColor: CupertinoColors.white,
            // 🏷️ inactiveThumbColor: অফ অবস্থায় থাম্ব রঙ
            // 🔹 Default: thumbColor
            // 📋 All Options: [Color?, null]
            inactiveThumbColor: CupertinoColors.white,
            // 🏷️ dragStartBehavior: ড্র্যাগ শুরু আচরণ
            // 🔹 Default: DragStartBehavior.start
            // 📋 All Options: [DragStartBehavior.start, DragStartBehavior.down]
            dragStartBehavior: DragStartBehavior.start,
            // 🏷️ autofocus: অটোফোকাস
            // 🔹 Default: false
            // 📋 All Options: [bool]
            autofocus: false,
          ),
        ),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: CupertinoSwitch)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 CupertinoSwitch ]

📌 CupertinoSwitch-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - iOS-ধাঁচের on/off toggle তৈরি করে, যা settings, notifications, privacy control-এ ব্যবহৃত হয়।

2. প্যারামিটার ম্যাপিং:
   - value, onChanged, activeTrackColor, inactiveTrackColor, thumbColor ইত্যাদি দিয়ে স্যুইচের বর্তমান অবস্থা ও ভিজ্যুয়াল স্টাইল সুন্দরভাবে নিয়ন্ত্রণ করা যায়।
================================================================================
*/
