// File: 05.CupertinoDatePicker_dateAndTime.dart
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
          title: const Text('Date & Time Picker'),
          // 🏷️ backgroundColor: অ্যাপ বারের রঙ
          // 🔹 Default: ThemeData.primaryColor
          // 📋 All Options: [Color?, null]
          backgroundColor: CupertinoColors.systemCyan,
          // 🏷️ foregroundColor: আইকন/টেক্সট রঙ
          // 🔹 Default: null
          // 📋 All Options: [Color?, null]
          foregroundColor: Colors.white,
        ),
        body: Center(
          child: SizedBox(
            height: 260,
            width: 330,
            child: CupertinoDatePicker(
              // 🏷️ mode: ডেট + টাইম মোড
              // 🔹 Default: CupertinoDatePickerMode.dateAndTime
              // 📋 All Options: [CupertinoDatePickerMode.dateAndTime, CupertinoDatePickerMode.date, CupertinoDatePickerMode.time]
              mode: CupertinoDatePickerMode.dateAndTime,
              // 🏷️ initialDateTime: ডিফল্ট নির্বাচন
              // 🔹 Default: DateTime.now()
              // 📋 All Options: [DateTime]
              initialDateTime: DateTime.now(),
              // 🏷️ minimumDate: সর্বনিম্ন তারিখ
              // 🔹 Default: null
              // 📋 All Options: [DateTime?, null]
              minimumDate: DateTime(2025, 1, 1),
              // 🏷️ maximumDate: সর্বোচ্চ তারিখ
              // 🔹 Default: null
              // 📋 All Options: [DateTime?, null]
              maximumDate: DateTime(2035, 12, 31),
              // 🏷️ minuteInterval: মিনিট step
              // 🔹 Default: 1
              // 📋 All Options: [int]
              minuteInterval: 15,
              // 🏷️ use24hFormat: ২৪ঘণ্টা ফরম্যাট
              // 🔹 Default: false
              // 📋 All Options: [bool]
              use24hFormat: true,
              // 🏷️ onDateTimeChanged: date/time বদলে গেলে
              // 🔹 Default: required
              // 📋 All Options: [ValueChanged<DateTime>]
              onDateTimeChanged: (value) {},
              // 🏷️ showDayOfWeek: সপ্তাহের দিন দেখানো হবে কি না
              // 🔹 Default: false
              // 📋 All Options: [bool]
              showDayOfWeek: true,
            ),
          ),
        ),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: CupertinoDatePicker.dateAndTime)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 CupertinoDatePicker ]

📌 CupertinoDatePicker dateAndTime-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - একসাথে date ও time নির্বাচন করতে iOS-style picker দিয়ে UI সহজ করে।

2. প্যারামিটার ম্যাপিং:
   - mode, initialDateTime, minimumDate, maximumDate, minuteInterval, use24hFormat, showDayOfWeek, onDateTimeChanged ইত্যাদি দিয়ে রিয়েল-ওয়ার্ল্ড scheduling UI তৈরি করা যায়।
================================================================================
*/
