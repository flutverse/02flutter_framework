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
     প্রবাহ দিক (LTR বা RTL)।

2. প্যারামিটার ম্যাপিং:
   - textDirection: TextDirection.ltr → বাম থেকে ডান (default for English)
   - textDirection: TextDirection.rtl → ডান থেকে বাম (Arabic/Hebrew)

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
  ltr,  // default
  rtl,
}

Usage in Row/Flex/Text:
  textDirection: TextDirection.ltr   // default
  textDirection: TextDirection.rtl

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
   - MediaQuery / Locale থেকে direction detect করুন
================================================================================
*/

/*
================================================================================
🇧🇩 2. লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Topic: TextDirection)
================================================================================

📌 উইজেটটির অবস্থান (Widget Hierarchy):
   MaterialApp ➔ Scaffold ➔ ... ➔ [ 🎯 TextDirection ]

📌 TextDirection-এর মূল কাজ ও ভূমিকা (Purpose & Role):

1. উদ্দেশ্য (Purpose):
   - TextDirection কী সমস্যা সমাধান করে এবং Flutter UI-তে কোথায় ব্যবহার হয় তা বোঝা।
   - প্রয়োজনীয় parent/child constraints, layout বা interaction-এর সঙ্গে এর সম্পর্ক বোঝা।
   - সাধারণ ব্যবহার, গুরুত্বপূর্ণ configuration এবং edge case শনাক্ত করা।

2. প্যারামিটার / কনফিগারেশন ম্যাপিং (Parameter Mapping):
   - `File`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `package`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `backgroundColor`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `foregroundColor`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `mainAxisAlignment`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `textDirection`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `width`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `height`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `color`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `Widget`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `Text`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `Note`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।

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
   - TextDirection-এর উদ্দেশ্য ও সঠিক ব্যবহারের ক্ষেত্র ব্যাখ্যা করতে পারা।
   - Section 1-এর runnable example থেকে গুরুত্বপূর্ণ configuration শনাক্ত করা।
   - Parent constraints, state এবং lifecycle-এর প্রভাব বুঝতে পারা।
   - বাস্তব responsive application-এ উপযুক্তভাবে ব্যবহার করতে পারা。

================================================================================
🇧🇩 3. TEXTDIRECTION – API / CONFIGURATION REFERENCE
================================================================================

TextDirection:
  // 1. File: এই ফাইলে ব্যবহৃত named argument
  // 2. package: এই ফাইলে ব্যবহৃত named argument
  // 3. backgroundColor: এই ফাইলে ব্যবহৃত named argument
  // 4. foregroundColor: এই ফাইলে ব্যবহৃত named argument
  // 5. mainAxisAlignment: এই ফাইলে ব্যবহৃত named argument
  // 6. textDirection: এই ফাইলে ব্যবহৃত named argument
  // 7. width: এই ফাইলে ব্যবহৃত named argument
  // 8. height: এই ফাইলে ব্যবহৃত named argument
  // 9. color: এই ফাইলে ব্যবহৃত named argument
  // 10. Widget: এই ফাইলে ব্যবহৃত named argument
  // 11. Text: এই ফাইলে ব্যবহৃত named argument
  // 12. Note: এই ফাইলে ব্যবহৃত named argument
  // 13. context: এই ফাইলে ব্যবহৃত named argument
  // 14. widgets: এই ফাইলে ব্যবহৃত named argument

  // নোট:
  // উপরের তালিকাটি এই ফাইলে শনাক্ত হওয়া configuration-কে নির্দেশ করে।
  // এটি Flutter SDK-এর সম্পূর্ণ constructor signature দাবি করে না।
  // Required positional arguments, inherited members এবং version-specific
  // parameters জানতে সংশ্লিষ্ট Flutter API documentation দেখুন।

================================================================================
🇧🇩 4. RELATED CONFIGURATION CLASS – প্রাসঙ্গিক CONFIGURATION / STYLE CLASS
================================================================================

প্রাসঙ্গিক configuration / style class:
  // এই ফাইলে শনাক্ত companion/configuration type: প্রাসঙ্গিক configuration / style class
  // এর property set সংশ্লিষ্ট SDK class-এর উপর নির্ভরশীল।
  // সাধারণত style, behavior, controller, delegate বা theme class
  // মূল widget/topic-এর আচরণ কনফিগার করে।
  // Section 1-এ companion object থাকলে সেটির property-গুলো পরিবর্তন করে পরীক্ষা করুন。

================================================================================
🇧🇩 5. EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================

📌 A. Basic use
   - `TextDirection`-এর মূল ব্যবহার এই ফাইলের Section 1-এর runnable example-এ দেখানো হয়েছে।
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
   - TextDirection, প্রাসঙ্গিক configuration / style class, BuildContext, LayoutBuilder, StatefulWidget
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
