// File: 04.MainAxisSize.dart
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('04.MainAxisSize Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // 🏷️ MainAxisSize.max — Row takes full available width
            // 🔹 mainAxisSize: MainAxisSize.max (default)
            // 📋 children: fixed boxes
            Row(
              mainAxisSize: MainAxisSize.max,
              children: [
                Container(width: 60, height: 60, color: Colors.deepPurple),
                const SizedBox(width: 12),
                Container(width: 60, height: 60, color: Colors.orange),
              ],
            ),
            const SizedBox(height: 20),
            // 🏷️ MainAxisSize.min — Row shrinks to children width
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(width: 60, height: 60, color: Colors.green),
                const SizedBox(width: 12),
                Container(width: 60, height: 60, color: Colors.blue),
              ],
            ),
          ],
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: MainAxisSize)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ Column ➔ [ 🎯 Row (MainAxisSize) ]

📌 MainAxisSize-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - MainAxisSize একটি enum যা নির্ধারণ করে Row/Column তার main axis-এ
     parent constraints-এর মধ্যে কতটা জায়গা নেওয়ার চেষ্টা করবে।

2. প্যারামিটার ম্যাপিং:
   - mainAxisSize: MainAxisSize.max → main axis-এ parent constraints যতটুকু অনুমতি দেয়, ততটুকু জায়গা নেয় (default)।
   - mainAxisSize: MainAxisSize.min → children-এর প্রয়োজনীয় জায়গা অনুযায়ী যতটা সম্ভব ছোট হয়, তবে parent constraints মানতে হয়।

3. মানগুলো:
   - MainAxisSize.max: main axis-এ সর্বোচ্চ অনুমোদিত extent নেয়।
   - MainAxisSize.min: children-এর প্রয়োজনীয় extent নেয়, যতক্ষণ তা parent constraints-এর সঙ্গে সামঞ্জস্যপূর্ণ।

================================================================================
*/

/*
================================================================================
MainAxisSize – ALL VALUES WITH DEFAULTS
================================================================================
enum MainAxisSize {
  max,  // default for Row and Column
  min,
}

Usage in Row/Column:
  mainAxisSize: MainAxisSize.max   // default
  mainAxisSize: MainAxisSize.min

Note: Row and Column default to MainAxisSize.max. Constraints can limit the actual size.
================================================================================
*/

/*
================================================================================
EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================
1. Snippet – switch between max and min dynamically:
   MainAxisSize size = MainAxisSize.min;
   Row(mainAxisSize: size, children: [...])

2. Related widgets:
   - Row, Column, Flex
   - MainAxisAlignment, CrossAxisAlignment

3. Practice tasks:
   - একই bounded parent-এর মধ্যে MainAxisSize.max ও min তুলনা করুন।
   - MainAxisSize.min দিয়ে Row-এর children center-এ রাখুন
   - max vs min-এর visual difference দেখুন
   - Column-এ verticalDirection সহ MainAxisSize পরীক্ষা করুন
================================================================================
*/

/*
================================================================================
🇧🇩 2. লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Topic: MainAxisSize)
================================================================================

📌 উইজেটটির অবস্থান (Widget Hierarchy):
   MaterialApp ➔ Scaffold ➔ ... ➔ [ 🎯 MainAxisSize ]

📌 MainAxisSize-এর মূল কাজ ও ভূমিকা (Purpose & Role):

1. উদ্দেশ্য (Purpose):
   - MainAxisSize কী সমস্যা সমাধান করে এবং Flutter UI-তে কোথায় ব্যবহার হয় তা বোঝা।
   - প্রয়োজনীয় parent/child constraints, layout বা interaction-এর সঙ্গে এর সম্পর্ক বোঝা।
   - সাধারণ ব্যবহার, গুরুত্বপূর্ণ configuration এবং edge case শনাক্ত করা।

2. প্যারামিটার / কনফিগারেশন ম্যাপিং (Parameter Mapping):
   - `mainAxisAlignment`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `mainAxisSize`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।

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
   - এটি state, controller বা layout configuration-এর সঙ্গে সম্পর্কিত হতে পারে।
   - Controller ব্যবহার করলে lifecycle শেষে `dispose()` করতে হবে; callback-এ state পরিবর্তন হলে parent rebuild হয়।

6. গুরুত্বপূর্ণ বিষয়:
   - Widget, helper class, enum এবং callback এক জিনিস নয়; সঠিক API category শনাক্ত করুন।
   - Default value ও null behavior Flutter SDK version অনুযায়ী যাচাই করুন।
   - Scroll/layout/animation/controller-সম্পর্কিত ক্ষেত্রে performance ও lifecycle গুরুত্বপূর্ণ।

📌 শেখার লক্ষ্য (Learning Objectives):
   - MainAxisSize-এর উদ্দেশ্য ও সঠিক ব্যবহারের ক্ষেত্র ব্যাখ্যা করতে পারা।
   - Section 1-এর runnable example থেকে গুরুত্বপূর্ণ configuration শনাক্ত করা।
   - Parent constraints, state এবং lifecycle-এর প্রভাব বুঝতে পারা।
   - বাস্তব responsive application-এ উপযুক্তভাবে ব্যবহার করতে পারা。

================================================================================
🇧🇩 3. MAINAXISSIZE – API / CONFIGURATION REFERENCE
================================================================================

MainAxisSize:
  // MainAxisSize is an enum used by Flex, Row, and Column.
  // Values: MainAxisSize.max and MainAxisSize.min.
  // Related layout settings: MainAxisAlignment and BoxConstraints.

  // নোট:
  // উপরের তালিকাটি এই ফাইলে শনাক্ত হওয়া configuration-কে নির্দেশ করে।
  // এটি Flutter SDK-এর সম্পূর্ণ constructor signature দাবি করে না।
  // Required positional arguments, inherited members এবং version-specific
  // parameters জানতে সংশ্লিষ্ট Flutter API documentation দেখুন।

================================================================================
🇧🇩 4. RELATED CONFIGURATION CLASS – প্রাসঙ্গিক CONFIGURATION / STYLE CLASS
================================================================================

প্রাসঙ্গিক configuration:
  // MainAxisSize-এর সঙ্গে Flex, Row, Column এবং MainAxisAlignment ব্যবহার করা হয়。
  // BoxConstraints parent-এর অনুমোদিত width/height সীমা নির্ধারণ করে।

================================================================================
🇧🇩 5. EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================

📌 A. Basic use
   - `MainAxisSize`-এর মূল ব্যবহার এই ফাইলের Section 1-এর runnable example-এ দেখানো হয়েছে।
   - প্রথমে সেই উদাহরণে ব্যবহৃত minimum configuration দিয়ে শুরু করুন।

📌 B. Configuration practice
   - Section 1-এ ব্যবহৃত `File, package, backgroundColor, foregroundColor, mainAxisAlignment` configuration একবারে একটি করে পরিবর্তন করুন।
   - প্রতিটি পরিবর্তনের পর UI/layout/interaction-এর ফলাফল পর্যবেক্ষণ করুন।

📌 C. Parent-child / lifecycle practice
   - একই widget-কে `Padding`, `Center`, `SizedBox` বা উপযুক্ত parent-এর মধ্যে রেখে আচরণ তুলনা করুন।
   - Controller বা callback থাকলে lifecycle এবং rebuild পর্যবেক্ষণ করুন।

📌 D. Edge cases
   - ছোট ও বড় screen, empty content, দীর্ঘ content এবং nested layout-এ পরীক্ষা করুন।
   - Unbounded constraints, overflow এবং accessibility বিবেচনা করুন।

📌 G. Important Related Widgets / APIs:
   - Row, Column, Flex, MainAxisAlignment, BoxConstraints
   - Padding
   - SizedBox
   - Center
   - LayoutBuilder

📌 H. Practice Tasks:
   1. Section 1-এর উদাহরণটি রান করে MainAxisSize-এর মূল কাজ নিজের ভাষায় লিখুন।
   2. Section 1-এ ব্যবহৃত প্রতিটি named argument আলাদা করে পরিবর্তন করুন।
   3. একই উদাহরণ ছোট ও বড় screen-এ পরীক্ষা করুন।
   4. উপযুক্ত parent widget দিয়ে nesting পরিবর্তন করে ফলাফল তুলনা করুন।
   5. Empty, long এবং boundary-case input দিয়ে পরীক্ষা করুন।
   6. প্রযোজ্য হলে state, callback বা controller lifecycle যাচাই করুন।
   7. বাস্তব application-এর একটি ছোট use case তৈরি করুন এবং accessibility/performance পরীক্ষা করুন।

================================================================================
*/
