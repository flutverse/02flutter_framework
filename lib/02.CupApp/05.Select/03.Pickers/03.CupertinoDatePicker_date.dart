// File: 03.CupertinoDatePicker_date.dart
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
          title: const Text('CupertinoDatePicker (Date)'),
          // 🏷️ backgroundColor: অ্যাপ বারের রঙ
          // 🔹 Default: ThemeData.primaryColor
          // 📋 All Options: [Color?, null]
          backgroundColor: CupertinoColors.systemRed,
          // 🏷️ foregroundColor: আইকন ও টেক্সটের রঙ
          // 🔹 Default: null
          // 📋 All Options: [Color?, null]
          foregroundColor: Colors.white,
        ),
        body: Center(
          child: SizedBox(
            height: 240,
            width: 320,
            child: CupertinoDatePicker(
              // 🏷️ mode: ডেট পিকার মোড
              // 🔹 Default: CupertinoDatePickerMode.dateAndTime
              // 📋 All Options: [CupertinoDatePickerMode.date, CupertinoDatePickerMode.time, CupertinoDatePickerMode.dateAndTime, CupertinoDatePickerMode.monthYear]
              mode: CupertinoDatePickerMode.date,
              // 🏷️ initialDateTime: ডিফল্ট নির্বাচিত তারিখ
              // 🔹 Default: DateTime.now()
              // 📋 All Options: [DateTime]
              initialDateTime: DateTime(2026, 9, 8),
              // 🏷️ minimumDate: সর্বনিম্ন গ্রহণযোগ্য তারিখ
              // 🔹 Default: null
              // 📋 All Options: [DateTime?, null]
              minimumDate: DateTime(2020, 1, 1),
              // 🏷️ maximumDate: সর্বোচ্চ গ্রহণযোগ্য তারিখ
              // 🔹 Default: null
              // 📋 All Options: [DateTime?, null]
              maximumDate: DateTime(2035, 12, 31),
              // 🏷️ minuteInterval: মিনিটের step
              // 🔹 Default: 1
              // 📋 All Options: [int]
              minuteInterval: 1,
              // 🏷️ use24hFormat: ২৪-ঘণ্টার ফরম্যাট
              // 🔹 Default: false
              // 📋 All Options: [bool]
              use24hFormat: true,
              // 🏷️ dateOrder: ডেট কলামের সজ্জা
              // 🔹 Default: locale default
              // 📋 All Options: [DatePickerDateOrder]
              dateOrder: DatePickerDateOrder.dmy,
              // 🏷️ onDateTimeChanged: তারিখ বদলে গেলে কলব্যাক
              // 🔹 Default: required
              // 📋 All Options: [ValueChanged<DateTime>]
              onDateTimeChanged: (value) {},
              // 🏷️ backgroundColor: পিকারের ব্যাকগ্রাউন্ড
              // 🔹 Default: null
              // 📋 All Options: [Color?, null]
              backgroundColor: CupertinoColors.systemGroupedBackground,
            ),
          ),
        ),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: CupertinoDatePicker)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 CupertinoDatePicker ]

📌 CupertinoDatePicker-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - iOS-ধাঁচের date selector তৈরি করে, যেখানে ব্যবহারকারী তারিখ বেছে নিতে পারে।

2. প্যারামিটার ম্যাপিং:
   - mode, initialDateTime, minimumDate, maximumDate, dateOrder, onDateTimeChanged ইত্যাদি দিয়ে date selection UXকে সঠিক ও user-friendly তৈরি করা হয়।
================================================================================
*/
