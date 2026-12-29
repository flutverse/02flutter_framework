// File: 05.TextDirection.dart
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('05.TextDirection Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // 🏷️ TextDirection.ltr — left to right
            // 🔹 textDirection: TextDirection.ltr
            Row(
              textDirection: TextDirection.ltr,
              children: [
                Container(width: 60, height: 60, color: Colors.deepPurple),
                const SizedBox(width: 10),
                Container(width: 60, height: 60, color: Colors.orange),
                const SizedBox(width: 10),
                Container(width: 60, height: 60, color: Colors.green),
              ],
            ),
            const SizedBox(height: 20),
            // 🏷️ TextDirection.rtl — right to left
            Row(
              textDirection: TextDirection.rtl,
              children: [
                Container(width: 60, height: 60, color: Colors.deepPurple),
                const SizedBox(width: 10),
                Container(width: 60, height: 60, color: Colors.orange),
                const SizedBox(width: 10),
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
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: TextDirection)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ Column ➔ [ 🎯 Row (TextDirection) ]

📌 TextDirection-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - TextDirection একটি enum যা নির্ধারণ করে text/layout-এর
     text এবং direction-aware layout-এর দিক (LTR বা RTL) নির্ধারণে ব্যবহৃত হয়।

2. প্যারামিটার ম্যাপিং:
   - TextDirection.ltr → বাম থেকে ডান।
   - TextDirection.rtl → ডান থেকে বাম।
   - explicit direction না দিলে widget সাধারণত ambient Directionality থেকে direction পায়।

3. মানগুলো:
   - TextDirection.ltr : Left-to-Right
   - TextDirection.rtl : Right-to-Left

================================================================================
*/

/*
================================================================================
TextDirection – ALL VALUES WITH DEFAULTS
================================================================================
enum TextDirection {
  ltr,
  rtl,
}

Usage in Row/Flex/Text:
  textDirection: TextDirection.ltr
  textDirection: TextDirection.rtl

Note: Widgets such as Text and Row can inherit direction from Directionality.

Note: Default resolves from ambient Directionality; explicit value overrides.
================================================================================
*/

/*
================================================================================
EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================
1. Snippet – inherit from context:
   Directionality.of(context) // returns TextDirection

2. Related widgets:
   - Directionality, Row, Column, Flex, Text, RichText

3. Practice tasks:
   - Arabic/Hebrew text render করে RTL দেখুন
   - textDirection change করে Row children order reverse হয় কিনা দেখুন
   - Directionality.of(context) দিয়ে inherited direction দেখুন।
   - Locale অনুযায়ী MaterialApp/WidgetsApp কীভাবে Directionality দেয় তা পরীক্ষা করুন।
================================================================================
*/

🇧🇩 3. TEXTDIRECTION – API / CONFIGURATION REFERENCE
================================================================================

TextDirection:
  // TextDirection enum values: ltr and rtl.
  // Row.textDirection and Text.textDirection can be set explicitly.
  // Otherwise, direction-aware widgets inherit Directionality.

  // নোট:
  // উপরের তালিকাটি এই ফাইলে শনাক্ত হওয়া configuration-কে নির্দেশ করে।
  // এটি Flutter SDK-এর সম্পূর্ণ constructor signature দাবি করে না।
  // Required positional arguments, inherited members এবং version-specific
  // parameters জানতে সংশ্লিষ্ট Flutter API documentation দেখুন।

================================================================================
🇧🇩 4. RELATED CONFIGURATION CLASS – প্রাসঙ্গিক CONFIGURATION / STYLE CLASS
================================================================================

প্রাসঙ্গিক configuration:
  // Directionality(textDirection: ...) একটি subtree-তে inherited direction দেয়।
  // Directionality.of(context) বর্তমান inherited TextDirection ফেরত দেয়।
  // Row-এর textDirection argument child ordering ও horizontal start/end-কে প্রভাবিত করে।

================================================================================
🇧🇩 5. EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================

📌 A. Basic use
   - `TextDirection`-এর মূল ব্যবহার এই ফাইলের Section 1-এর runnable example-এ দেখানো হয়েছে।
   - প্রথমে সেই উদাহরণে ব্যবহৃত minimum configuration দিয়ে শুরু করুন।

📌 B. Configuration practice
   - Section 1-এ ব্যবহৃত `textDirection` পরিবর্তন করে Row-এর child order দেখুন।
   - Directionality widget দিয়ে inherited LTR ও RTL context তৈরি করুন।
   - প্রতিটি পরিবর্তনের পর UI/layout/interaction-এর ফলাফল পর্যবেক্ষণ করুন।

📌 C. Parent-child / lifecycle practice
   - একই widget-কে `Padding`, `Center`, `SizedBox` বা উপযুক্ত parent-এর মধ্যে রেখে আচরণ তুলনা করুন।
   - Controller বা callback থাকলে lifecycle এবং rebuild পর্যবেক্ষণ করুন।

📌 D. Edge cases
   - ছোট ও বড় screen, empty content, দীর্ঘ content এবং nested layout-এ পরীক্ষা করুন।
   - Unbounded constraints, overflow এবং accessibility বিবেচনা করুন।

📌 G. Important Related Widgets / APIs:
   - Directionality, Row, Text, RichText, Directionality.of(context)
   - Padding
   - SizedBox
   - Center
   - LayoutBuilder

📌 H. Practice Tasks:
   1. Section 1-এর উদাহরণটি রান করে TextDirection-এর মূল কাজ নিজের ভাষায় লিখুন।
   2. Section 1-এ ব্যবহৃত প্রতিটি named argument আলাদা করে পরিবর্তন করুন।
   3. একই উদাহরণ ছোট ও বড় screen-এ পরীক্ষা করুন।
   4. উপযুক্ত parent widget দিয়ে nesting পরিবর্তন করে ফলাফল তুলনা করুন।
   5. Empty, long এবং boundary-case input দিয়ে পরীক্ষা করুন।
   6. প্রযোজ্য হলে state, callback বা controller lifecycle যাচাই করুন।
   7. বাস্তব application-এর একটি ছোট use case তৈরি করুন এবং accessibility/performance পরীক্ষা করুন।

================================================================================
*/
