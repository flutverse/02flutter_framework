// File: 04.CupertinoDatePicker_time.dart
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
          title: const Text('CupertinoDatePicker (Time)'),
          // 🏷️ backgroundColor: অ্যাপ বারের রঙ
          // 🔹 Default: ThemeData.primaryColor
          // 📋 All Options: [Color?, null]
          backgroundColor: CupertinoColors.systemOrange,
          // 🏷️ foregroundColor: আইকন/টেক্সট রঙ
          // 🔹 Default: null
          // 📋 All Options: [Color?, null]
          foregroundColor: Colors.white,
        ),
        body: Center(
          child: SizedBox(
            height: 220,
            width: 280,
            child: CupertinoDatePicker(
              // 🏷️ mode: টাইম মোড
              // 🔹 Default: CupertinoDatePickerMode.dateAndTime
              // 📋 All Options: [CupertinoDatePickerMode.time, CupertinoDatePickerMode.dateAndTime]
              mode: CupertinoDatePickerMode.time,
              // 🏷️ initialDateTime: শুরুতে নির্বাচিত সময়
              // 🔹 Default: DateTime.now()
              // 📋 All Options: [DateTime]
              initialDateTime: DateTime(2026, 9, 8, 9, 30),
              // 🏷️ minimumDate: ন্যূনতম সময়
              // 🔹 Default: null
              // 📋 All Options: [DateTime?, null]
              minimumDate: DateTime(2026, 9, 8, 7, 0),
              // 🏷️ maximumDate: সর্বোচ্চ সময়
              // 🔹 Default: null
              // 📋 All Options: [DateTime?, null]
              maximumDate: DateTime(2026, 9, 8, 21, 0),
              // 🏷️ minuteInterval: মিনিট step
              // 🔹 Default: 1
              // 📋 All Options: [int]
              minuteInterval: 5,
              // 🏷️ use24hFormat: ২৪-ঘণ্টার ব্যবহার
              // 🔹 Default: false
              // 📋 All Options: [bool]
              use24hFormat: true,
              // 🏷️ showTimeSeparator: separator দেখানো হবে কি না
              // 🔹 Default: false
              // 📋 All Options: [bool]
              showTimeSeparator: true,
              // 🏷️ onDateTimeChanged: সময় পরিবর্তন হলে কলব্যাক
              // 🔹 Default: required
              // 📋 All Options: [ValueChanged<DateTime>]
              onDateTimeChanged: (value) {},
            ),
          ),
        ),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: CupertinoDatePicker.time)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 CupertinoDatePicker ]

📌 CupertinoDatePicker time-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - time-only selector তৈরি করে, যেখানে ব্যবহারকারী ঘন্টা, মিনিট ও AM/PM বা ২৪-ঘণ্টা ফরম্যাট বেছে নিতে পারে।

2. প্যারামিটার ম্যাপিং:
   - mode, initialDateTime, minuteInterval, use24hFormat, showTimeSeparator, onDateTimeChanged ইত্যাদি দিয়ে সময় নির্বাচন UX সহজ ও iOS-ধাঁচের করা হয়।
================================================================================
*/
