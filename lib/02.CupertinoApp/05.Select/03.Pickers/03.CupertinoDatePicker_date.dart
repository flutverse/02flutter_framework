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

/*
================================================================================
🇧🇩 2. লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Topic: CupertinoDatePicker date)
================================================================================

📌 উইজেটটির অবস্থান (Widget Hierarchy):
   CupertinoApp ➔ CupertinoPageScaffold ➔ ... ➔ [ 🎯 CupertinoDatePicker date ]

📌 CupertinoDatePicker date-এর মূল কাজ ও ভূমিকা (Purpose & Role):

1. উদ্দেশ্য (Purpose):
   - CupertinoDatePicker date কী সমস্যা সমাধান করে এবং Flutter UI-তে কোথায় ব্যবহার হয় তা বোঝা।
   - প্রয়োজনীয় parent/child constraints, layout বা interaction-এর সঙ্গে এর সম্পর্ক বোঝা।
   - সাধারণ ব্যবহার, গুরুত্বপূর্ণ configuration এবং edge case শনাক্ত করা।

2. প্যারামিটার / কনফিগারেশন ম্যাপিং (Parameter Mapping):
   - `File`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `package`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `Default`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `Options`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `backgroundColor`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `foregroundColor`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `height`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `width`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `mode`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `initialDateTime`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `minimumDate`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `maximumDate`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।

3. প্রধান বৈশিষ্ট্য (Key Features):
   - API / configuration বোঝা
   - Parent-child relationship ও constraints
   - Layout, rendering অথবা interaction-এর প্রভাব
   - Responsive behavior ও edge-case handling
   - Accessibility এবং performance বিবেচনা

4. Child Relationship:
   - এটি Widget হলে child/children গ্রহণ করে কি না তা constructor অনুযায়ী নির্ধারিত হয়।
   - Helper, enum বা controller হলে নিজে Widget tree-তে child node তৈরি করে না।
   - Parent widget-এর মাধ্যমে UI tree-তে ব্যবহার করা হয়।

5. State Management:
   - নিজে stateful হলে controller/state lifecycle ও dispose করার নিয়ম মানতে হবে।
   - অন্যথায় parent state, callback বা controller-এর মাধ্যমে পরিবর্তন নিয়ন্ত্রণ করা হয়।

6. গুরুত্বপূর্ণ বিষয়:
   - Widget, helper class, enum এবং callback এক জিনিস নয়; সঠিক API category শনাক্ত করুন।
   - Default value ও null behavior Flutter SDK version অনুযায়ী যাচাই করুন।
   - Scroll/layout/animation/controller-সম্পর্কিত ক্ষেত্রে performance ও lifecycle গুরুত্বপূর্ণ।

📌 শেখার লক্ষ্য (Learning Objectives):
   - CupertinoDatePicker date-এর উদ্দেশ্য ও সঠিক ব্যবহারের ক্ষেত্র ব্যাখ্যা করতে পারা।
   - Section 1-এর runnable example থেকে গুরুত্বপূর্ণ configuration শনাক্ত করা।
   - Parent constraints, state এবং lifecycle-এর প্রভাব বুঝতে পারা।
   - বাস্তব responsive application-এ উপযুক্তভাবে ব্যবহার করতে পারা。

================================================================================
🇧🇩 3. CUPERTINODATEPICKER DATE – API / CONFIGURATION REFERENCE
================================================================================

CupertinoDatePicker date:
  // 1. File: এই ফাইলে ব্যবহৃত named argument
  // 2. package: এই ফাইলে ব্যবহৃত named argument
  // 3. Default: এই ফাইলে ব্যবহৃত named argument
  // 4. Options: এই ফাইলে ব্যবহৃত named argument
  // 5. backgroundColor: এই ফাইলে ব্যবহৃত named argument
  // 6. foregroundColor: এই ফাইলে ব্যবহৃত named argument
  // 7. height: এই ফাইলে ব্যবহৃত named argument
  // 8. width: এই ফাইলে ব্যবহৃত named argument
  // 9. mode: এই ফাইলে ব্যবহৃত named argument
  // 10. initialDateTime: এই ফাইলে ব্যবহৃত named argument
  // 11. minimumDate: এই ফাইলে ব্যবহৃত named argument
  // 12. maximumDate: এই ফাইলে ব্যবহৃত named argument
  // 13. minuteInterval: এই ফাইলে ব্যবহৃত named argument
  // 14. use24hFormat: এই ফাইলে ব্যবহৃত named argument

  // নোট:
  // উপরের তালিকাটি এই ফাইলে শনাক্ত হওয়া configuration-কে নির্দেশ করে।
  // এটি Flutter SDK-এর সম্পূর্ণ constructor signature দাবি করে না।
  // Required positional arguments, inherited members এবং version-specific
  // parameters জানতে সংশ্লিষ্ট Flutter API documentation দেখুন।

================================================================================
🇧🇩 4. RELATED CONFIGURATION CLASS – THEMEDATA
================================================================================

ThemeData:
  // এই ফাইলে শনাক্ত companion/configuration type: ThemeData
  // এর property set সংশ্লিষ্ট SDK class-এর উপর নির্ভরশীল।
  // সাধারণত style, behavior, controller, delegate বা theme class
  // মূল widget/topic-এর আচরণ কনফিগার করে।
  // Section 1-এ companion object থাকলে সেটির property-গুলো পরিবর্তন করে পরীক্ষা করুন。

================================================================================
🇧🇩 5. EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================

📌 A. Basic use
   - `CupertinoDatePicker date`-এর মূল ব্যবহার এই ফাইলের Section 1-এর runnable example-এ দেখানো হয়েছে।
   - প্রথমে সেই উদাহরণে ব্যবহৃত minimum configuration দিয়ে শুরু করুন।

📌 B. Configuration practice
   - Section 1-এ ব্যবহৃত `File, package, Default, Options, backgroundColor` configuration একবারে একটি করে পরিবর্তন করুন।
   - প্রতিটি পরিবর্তনের পর UI/layout/interaction-এর ফলাফল পর্যবেক্ষণ করুন।

📌 C. Parent-child / lifecycle practice
   - একই widget-কে `Padding`, `Center`, `SizedBox` বা উপযুক্ত parent-এর মধ্যে রেখে আচরণ তুলনা করুন।
   - Controller বা callback থাকলে lifecycle এবং rebuild পর্যবেক্ষণ করুন।

📌 D. Edge cases
   - ছোট ও বড় screen, empty content, দীর্ঘ content এবং nested layout-এ পরীক্ষা করুন।
   - Unbounded constraints, overflow এবং accessibility বিবেচনা করুন।

📌 G. Important Related Widgets / APIs:
   - CupertinoDatePicker date, ThemeData, BuildContext, LayoutBuilder, StatefulWidget
   - Padding
   - SizedBox
   - Center
   - LayoutBuilder

📌 H. Practice Tasks:
   1. Section 1-এর উদাহরণটি রান করে CupertinoDatePicker date-এর মূল কাজ নিজের ভাষায় লিখুন।
   2. Section 1-এ ব্যবহৃত প্রতিটি named argument আলাদা করে পরিবর্তন করুন।
   3. একই উদাহরণ ছোট ও বড় screen-এ পরীক্ষা করুন।
   4. উপযুক্ত parent widget দিয়ে nesting পরিবর্তন করে ফলাফল তুলনা করুন।
   5. Empty, long এবং boundary-case input দিয়ে পরীক্ষা করুন।
   6. প্রযোজ্য হলে state, callback বা controller lifecycle যাচাই করুন।
   7. বাস্তব application-এর একটি ছোট use case তৈরি করুন এবং accessibility/performance পরীক্ষা করুন।

================================================================================
*/
