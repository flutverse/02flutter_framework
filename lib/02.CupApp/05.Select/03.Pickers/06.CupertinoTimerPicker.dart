// File: 06.CupertinoTimerPicker.dart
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
          title: const Text('CupertinoTimerPicker'),
          // 🏷️ backgroundColor: অ্যাপ বারের রঙ
          // 🔹 Default: ThemeData.primaryColor
          // 📋 All Options: [Color?, null]
          backgroundColor: CupertinoColors.systemYellow,
          // 🏷️ foregroundColor: আইকন/টেক্সট রঙ
          // 🔹 Default: null
          // 📋 All Options: [Color?, null]
          foregroundColor: Colors.black,
        ),
        body: Center(
          child: CupertinoTimerPicker(
            // 🏷️ mode: টাইমার picker's মড
            // 🔹 Default: CupertinoTimerPickerMode.hms
            // 📋 All Options: [CupertinoTimerPickerMode.hms, CupertinoTimerPickerMode.hm, CupertinoTimerPickerMode.ms]
            mode: CupertinoTimerPickerMode.hms,
            // 🏷️ initialTimerDuration: শুরুতে রাখার টাইম
            // 🔹 Default: Duration.zero
            // 📋 All Options: [Duration]
            initialTimerDuration: const Duration(minutes: 5, seconds: 30),
            // 🏷️ minuteInterval: মিনিটের step size
            // 🔹 Default: 1
            // 📋 All Options: [int]
            minuteInterval: 1,
            // 🏷️ secondInterval: সেকেন্ডের step size
            // 🔹 Default: 1
            // 📋 All Options: [int]
            secondInterval: 5,
            // 🏷️ alignment: পিকারের alignment
            // 🔹 Default: Alignment.center
            // 📋 All Options: [AlignmentGeometry]
            alignment: Alignment.center,
            // 🏷️ backgroundColor: ব্যাকগ্রাউন্ড রঙ
            // 🔹 Default: null
            // 📋 All Options: [Color?, null]
            backgroundColor: CupertinoColors.systemGroupedBackground,
            // 🏷️ onTimerDurationChanged: টাইমার ডিউরেশন বদলে গেলে কলব্যাক
            // 🔹 Default: required
            // 📋 All Options: [ValueChanged<Duration>]
            onTimerDurationChanged: (value) {},
            // 🏷️ changeReportingBehavior: callback report করার আচরণ
            // 🔹 Default: ChangeReportingBehavior.onScrollUpdate
            // 📋 All Options: [ChangeReportingBehavior.onScrollUpdate, ChangeReportingBehavior.onScrollEnd]
            changeReportingBehavior: ChangeReportingBehavior.onScrollUpdate,
          ),
        ),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: CupertinoTimerPicker)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 CupertinoTimerPicker ]

📌 CupertinoTimerPicker-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - countdown duration বা workout timer-এ ব্যবহারের জন্য iOS-style timer picker তৈরি করে।

2. প্যারামিটার ম্যাপিং:
   - mode, initialTimerDuration, minuteInterval, secondInterval, alignment, onTimerDurationChanged, changeReportingBehavior ইত্যাদি দিয়ে countdown duration selection সহজ ও precise করা যায়।
================================================================================
*/
