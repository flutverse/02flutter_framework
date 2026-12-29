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

🇧🇩 3. MAINAXISSIZE – API / CONFIGURATION REFERENCE
================================================================================

MainAxisSize:
  // MainAxisSize values: max and min.
  // Row/Column constructor default: MainAxisSize.max.
  // Related layout properties: mainAxisAlignment and constraints.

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
   - Section 1-এ ব্যবহৃত `mainAxisSize` ও `mainAxisAlignment` configuration একবারে একটি করে পরিবর্তন করুন।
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
