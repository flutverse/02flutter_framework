// File: 06.VerticalDirection.dart
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('06.VerticalDirection Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // 🏷️ VerticalDirection.up — first child is placed at the bottom
            // 🔹 verticalDirection: VerticalDirection.up
            Column(
              verticalDirection: VerticalDirection.up,
              children: [
                Container(width: 60, height: 60, color: Colors.deepPurple),
                const SizedBox(height: 10),
                Container(width: 60, height: 60, color: Colors.orange),
                const SizedBox(height: 10),
                Container(width: 60, height: 60, color: Colors.green),
              ],
            ),
            const SizedBox(height: 20),
            // 🏷️ VerticalDirection.down — first child is placed at the top (default)
            Column(
              verticalDirection: VerticalDirection.down,
              children: [
                Container(width: 60, height: 60, color: Colors.deepPurple),
                const SizedBox(height: 10),
                Container(width: 60, height: 60, color: Colors.orange),
                const SizedBox(height: 10),
                Container(width: 60, height: 60, color: Colors.green),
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
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: VerticalDirection)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ Column ➔ [ 🎯 Column (VerticalDirection) ]

📌 VerticalDirection-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - VerticalDirection একটি enum যা নির্ধারণ করে Column-এর children
     child-গুলোর vertical order নিচ থেকে উপরে (up) নাকি উপর থেকে নিচে (down) হবে।

2. প্যারামিটার ম্যাপিং:
   - verticalDirection: VerticalDirection.up → প্রথম child নিচে থাকে, পরের child-গুলো উপরের দিকে সাজে।
   - verticalDirection: VerticalDirection.down → প্রথম child উপরে থাকে, পরের child-গুলো নিচের দিকে সাজে (default)।

3. মানগুলো:
   - VerticalDirection.up   : bottom to top
   - VerticalDirection.down : top to bottom (default)

================================================================================
*/

/*
================================================================================
VerticalDirection – ALL VALUES WITH DEFAULTS
================================================================================
enum VerticalDirection {
  up,
  down, // default for Row and Column
}

Usage in Column/Flex:
  verticalDirection: VerticalDirection.up
  verticalDirection: VerticalDirection.down // default

Note: Row and Column default to VerticalDirection.down.
================================================================================
*/

/*
================================================================================
EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================
1. Snippet – toggle direction:
   VerticalDirection dir = VerticalDirection.down;
   Column(verticalDirection: dir, children: [...])

2. Related widgets:
   - Column, Row, Flex, Stack

3. Practice tasks:
   - Column-এ verticalDirection: down দিন এবং children order লক্ষ্য করুন
   - MainAxisAlignment শামিল করে দেখুন কীভাবে behave করে
   - Row-তেও verticalDirection ব্যবহার করে cross-axis start/end-এর প্রভাব দেখুন।
================================================================================
*/

🇧🇩 3. VERTICALDIRECTION – API / CONFIGURATION REFERENCE
================================================================================

VerticalDirection:
  // VerticalDirection enum values: up and down.
  // Row and Column constructor default: VerticalDirection.down.
  // Related layout properties: mainAxisAlignment and crossAxisAlignment.

  // নোট:
  // উপরের তালিকাটি এই ফাইলে শনাক্ত হওয়া configuration-কে নির্দেশ করে।
  // এটি Flutter SDK-এর সম্পূর্ণ constructor signature দাবি করে না।
  // Required positional arguments, inherited members এবং version-specific
  // parameters জানতে সংশ্লিষ্ট Flutter API documentation দেখুন।

================================================================================
🇧🇩 4. RELATED CONFIGURATION CLASS – প্রাসঙ্গিক CONFIGURATION / STYLE CLASS
================================================================================

প্রাসঙ্গিক configuration:
  // Flex, Row এবং Column verticalDirection গ্রহণ করে।
  // Column-এর main axis vertical; Row-এর cross axis vertical.
  // তাই এটি Column-এর child order এবং Row-এর cross-axis start/end-কে প্রভাবিত করে।

================================================================================
🇧🇩 5. EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================

📌 A. Basic use
   - `VerticalDirection`-এর মূল ব্যবহার এই ফাইলের Section 1-এর runnable example-এ দেখানো হয়েছে।
   - প্রথমে সেই উদাহরণে ব্যবহৃত minimum configuration দিয়ে শুরু করুন।

📌 B. Configuration practice
   - Section 1-এ ব্যবহৃত `verticalDirection` পরিবর্তন করে Column-এর child order দেখুন।
   - Row-তে verticalDirection পরিবর্তন করে cross-axis start/end alignment পরীক্ষা করুন।
   - প্রতিটি পরিবর্তনের পর UI/layout/interaction-এর ফলাফল পর্যবেক্ষণ করুন।

📌 C. Parent-child / lifecycle practice
   - একই widget-কে `Padding`, `Center`, `SizedBox` বা উপযুক্ত parent-এর মধ্যে রেখে আচরণ তুলনা করুন।
   - Controller বা callback থাকলে lifecycle এবং rebuild পর্যবেক্ষণ করুন।

📌 D. Edge cases
   - ছোট ও বড় screen, empty content, দীর্ঘ content এবং nested layout-এ পরীক্ষা করুন।
   - Unbounded constraints, overflow এবং accessibility বিবেচনা করুন।

📌 G. Important Related Widgets / APIs:
   - Flex, Row, Column, MainAxisAlignment, CrossAxisAlignment
   - Padding
   - SizedBox
   - Center
   - LayoutBuilder

📌 H. Practice Tasks:
   1. Section 1-এর উদাহরণটি রান করে VerticalDirection-এর মূল কাজ নিজের ভাষায় লিখুন।
   2. Section 1-এ ব্যবহৃত প্রতিটি named argument আলাদা করে পরিবর্তন করুন।
   3. একই উদাহরণ ছোট ও বড় screen-এ পরীক্ষা করুন।
   4. উপযুক্ত parent widget দিয়ে nesting পরিবর্তন করে ফলাফল তুলনা করুন।
   5. Empty, long এবং boundary-case input দিয়ে পরীক্ষা করুন।
   6. প্রযোজ্য হলে state, callback বা controller lifecycle যাচাই করুন।
   7. বাস্তব application-এর একটি ছোট use case তৈরি করুন এবং accessibility/performance পরীক্ষা করুন।

================================================================================
*/
