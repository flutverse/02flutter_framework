// File: 01.ShrinkWrap.dart
import 'package:flutter/material.dart';

// ============================================================================
// Section 1: COMPLETE RUNNABLE EXAMPLE
// ============================================================================
void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('01.ShrinkWrap Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          // 🏷️ shrinkWrap: true → ListView/GridView আলোকের মত ছোট হবে (শুধু content এর সমান)
          // 🔹 Default: false
          // 📋 Values: true, false
          Expanded(
            child: ListView(
              // 🏷️ shrinkWrap: content যতটুকু ঠিক ততটুকু height নেবে
              // 🔹 Default: false (পুরো available space নেয়)
              // 📋 Values: true, false
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              children: const [
                ListTile(title: Text(" shrinkWrap = true")),
                ListTile(title: Text(" Item 2")),
                ListTile(title: Text(" Item 3")),
              ],
            ),
          ),
          // 🏷️ shrinkWrap: false → পুরো জায়গা নেবে এবং scroll হবে
          // 🔹 Default: false
          // 📋 Values: true, false
          Expanded(
            child: ListView(
              shrinkWrap: false,
              children: const [
                ListTile(title: Text("shrinkWrap = false (default)")),
                ListTile(title: Text(" Item 2")),
                ListTile(title: Text(" Item 3")),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}

/*
================================================================================
লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: shrinkWrap)
================================================================================

📌 উইজেটটির অবস্থান (Widget Hierarchy):
   MaterialApp ➔ Scaffold ➔ Column ➔ [ 🎯 ListView/GridView (shrinkWrap property) ]

📌 shrinkWrap-এর মূল কাজ ও ভূমিকা (Purpose & Role):

1. উদ্দেশ্য (Purpose):
   - ListView / GridView / CustomScrollView-এর shrinkWrap property নির্ধারণ করে
     scrollable widgetটি কেবল তার content যতটুকু জায়গা লাগবে ততটুকুই নেবে নাকি parent-এর পুরো available space নিয়ে নেবে।
   - shrinkWrap: true হলে widgetটি তার content অনুযায়ী shrink হয় (আলোকের মত)।
   - shrinkWrap: false (default) হলে widgetটি parent-এর সর্বোচ্চ available space দখল করে এবং ভেতরে scroll করা যায়।
   - সাধারণ ব্যবহার: Column এর ভেতরে ListView বসানো, Nested scrolling, SingleChildScrollView এর ভেতরে ListView।

2. প্যারামিটার ম্যাপিং (Parameter Mapping):
   - shrinkWrap: true → content এর সমান height (পরের widget-কে জায়গা দেয়)
   - shrinkWrap: false → পুরো available height নেয় (Expanded এর মত আচরণ)
   - physics: NeverScrollableScrollPhysics এর সাথে shrinkWrap দিলে nested scroll সমস্যা সমাধান হয়।

3. প্রধান বৈশিষ্ট্য (Key Features):
   - Content অনুযায়ী sizing: ছোট content হলে ছোট, বড় হলে বড়।
   - Nested scroll করা যায়: Column / SingleChildScrollView এর মধ্যে ListView ব্যবহারে অসুবিধা হয় না।
   - Performance cost: shrinkWrap: true হলে সব child একসাথে layout হয় (lazy না হয়ে eager) — বড় list এ ধীর হতে পারে।

4. Child Relationship:
   - shrinkWrap একটি property, কোনো widget নয়।
   - এটি ListView, GridView, CustomScrollView, SingleChildScrollView এ ব্যবহৃত হয়।
   - Column এর ভেতরে ListView দিলে shrinkWrap: true না দিলে unbounded height error আসে।

5. State Management:
   - shrinkWrap নিজে state রাখে না।

6. গুরুত্বপূর্ণ বিষয়:
   - shrinkWrap: true দিলে performance কমে (সব item একবারে build হয়)। বড় list (১০০+ item) এর জন্য shrinkWrap avoid করুন।
   - ScrollDirection এর সাথে shrinkWrap কাজ করে — vertical হলে height, horizontal হলে width অনুযায়ী shrink হয়।

📌 শেখার লক্ষ্য (Learning Objectives):
   - shrinkWrap-এর কাজ বুঝতে পারা।
   - Column-এর ভেতরে ListView ব্যবহারে shrinkWrap কেন দরকার জানা।
   - shrinkWrap: true/false এর মধ্যে পার্থক্য দেখা।
   - Nested scrolling সমস্যা সমাধান করা।
================================================================================
*/

/*
================================================================================
WRAP/EMPTY – NO Companion (শুধু SHRINKWRAP PROPERTY)
================================================================================
shrinkWrap কোনো ক্লাস বা enum নয় — এটি ListView, GridView,
CustomScrollView, SingleChildScrollView এর একটি bool property।

Default: false

ListView/GridView constructor-এ ব্যবহার:
  shrinkWrap: true   // content অনুযায়ী ছোট হবে
  shrinkWrap: false  // default — পুরো জায়গা নেবে

// 📋 All Scrollable Widgets with shrinkWrap:
- ListView (shrinkWrap)
- GridView (shrinkWrap)
- CustomScrollView (shrinkWrap)
- SingleChildScrollView (এর নিজস্ব আচরণ আছে)

================================================================================
EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================

A. Column-এর ভেতরে shrinkWrap ব্যবহার (সবচেয়ে সাধারণ প্রয়োজন):
   Column(
     children: [
       Text('Header'),
       ListView(
         shrinkWrap: true,
         physics: NeverScrollableScrollPhysics(),
         children: [...],
       ),
     ],
   )

B. GridView-এর সাথে:
   GridView.count(
     crossAxisCount: 2,
     shrinkWrap: true,
     physics: NeverScrollableScrollPhysics(),
     children: [...],
   )

C. ⚠️ Performance সতর্কতা:
   shrinkWrap: true হলে ListView এর builder ও সব item একসাথে layout করে —
   performance উল্লেখযোগ্যভাবে কমে। বড় list এ shrinkWrap ব্যবহার করবেন না।
   ছোট list (< 50 item) বা fixed content এর জন্য shrinkWrap ঠিক আছে।

📌 Related Widgets:
   - ListView, GridView, CustomScrollView
   - SingleChildScrollView
   - Column, Expanded

📌 Practice Tasks:
   1. একটি Column-এর ভেতরে shrinkWrap: true সহ ListView বসান।
   2. shrinkWrap: false দিলে কী error আসে দেখুন — তারপর সমাধান করুন।
   3. SingleChildScrollView এর ভেতরে shrinkWrap: true সহ ListView বসান।
   4. horizontal ListView-এ shrinkWrap ব্যবহার করুন।

================================================================================
*/

/*
================================================================================
🇧🇩 2. লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Topic: ShrinkWrap)
================================================================================

📌 উইজেটটির অবস্থান (Widget Hierarchy):
   MaterialApp ➔ Scaffold ➔ ... ➔ [ 🎯 ShrinkWrap ]

📌 ShrinkWrap-এর মূল কাজ ও ভূমিকা (Purpose & Role):

1. উদ্দেশ্য (Purpose):
   - ShrinkWrap কী সমস্যা সমাধান করে এবং Flutter UI-তে কোথায় ব্যবহার হয় তা বোঝা।
   - প্রয়োজনীয় parent/child constraints, layout বা interaction-এর সঙ্গে এর সম্পর্ক বোঝা।
   - সাধারণ ব্যবহার, গুরুত্বপূর্ণ configuration এবং edge case শনাক্ত করা।

2. প্যারামিটার / কনফিগারেশন ম্যাপিং (Parameter Mapping):
   - `File`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `package`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `backgroundColor`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `foregroundColor`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `shrinkWrap`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `Default`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `Values`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `physics`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `Widget`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `sizing`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `cost`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `Relationship`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।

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
   - ShrinkWrap-এর উদ্দেশ্য ও সঠিক ব্যবহারের ক্ষেত্র ব্যাখ্যা করতে পারা।
   - Section 1-এর runnable example থেকে গুরুত্বপূর্ণ configuration শনাক্ত করা।
   - Parent constraints, state এবং lifecycle-এর প্রভাব বুঝতে পারা।
   - বাস্তব responsive application-এ উপযুক্তভাবে ব্যবহার করতে পারা。

================================================================================
🇧🇩 3. SHRINKWRAP – API / CONFIGURATION REFERENCE
================================================================================

ShrinkWrap:
  // 1. File: এই ফাইলে ব্যবহৃত named argument
  // 2. package: এই ফাইলে ব্যবহৃত named argument
  // 3. backgroundColor: এই ফাইলে ব্যবহৃত named argument
  // 4. foregroundColor: এই ফাইলে ব্যবহৃত named argument
  // 5. shrinkWrap: এই ফাইলে ব্যবহৃত named argument
  // 6. Default: এই ফাইলে ব্যবহৃত named argument
  // 7. Values: এই ফাইলে ব্যবহৃত named argument
  // 8. physics: এই ফাইলে ব্যবহৃত named argument
  // 9. Widget: এই ফাইলে ব্যবহৃত named argument
  // 10. sizing: এই ফাইলে ব্যবহৃত named argument
  // 11. cost: এই ফাইলে ব্যবহৃত named argument
  // 12. Relationship: এই ফাইলে ব্যবহৃত named argument
  // 13. Management: এই ফাইলে ব্যবহৃত named argument
  // 14. crossAxisCount: এই ফাইলে ব্যবহৃত named argument

  // নোট:
  // উপরের তালিকাটি এই ফাইলে শনাক্ত হওয়া configuration-কে নির্দেশ করে।
  // এটি Flutter SDK-এর সম্পূর্ণ constructor signature দাবি করে না।
  // Required positional arguments, inherited members এবং version-specific
  // parameters জানতে সংশ্লিষ্ট Flutter API documentation দেখুন।

================================================================================
🇧🇩 4. RELATED CONFIGURATION CLASS – NEVERSCROLLABLESCROLLPHYSICS
================================================================================

NeverScrollableScrollPhysics:
  // এই ফাইলে শনাক্ত companion/configuration type: NeverScrollableScrollPhysics
  // এর property set সংশ্লিষ্ট SDK class-এর উপর নির্ভরশীল।
  // সাধারণত style, behavior, controller, delegate বা theme class
  // মূল widget/topic-এর আচরণ কনফিগার করে।
  // Section 1-এ companion object থাকলে সেটির property-গুলো পরিবর্তন করে পরীক্ষা করুন。

================================================================================
🇧🇩 5. EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================

📌 A. Basic use
   - `ShrinkWrap`-এর মূল ব্যবহার এই ফাইলের Section 1-এর runnable example-এ দেখানো হয়েছে।
   - প্রথমে সেই উদাহরণে ব্যবহৃত minimum configuration দিয়ে শুরু করুন।

📌 B. Configuration practice
   - Section 1-এ ব্যবহৃত `File, package, backgroundColor, foregroundColor, shrinkWrap` configuration একবারে একটি করে পরিবর্তন করুন।
   - প্রতিটি পরিবর্তনের পর UI/layout/interaction-এর ফলাফল পর্যবেক্ষণ করুন।

📌 C. Parent-child / lifecycle practice
   - একই widget-কে `Padding`, `Center`, `SizedBox` বা উপযুক্ত parent-এর মধ্যে রেখে আচরণ তুলনা করুন।
   - Controller বা callback থাকলে lifecycle এবং rebuild পর্যবেক্ষণ করুন।

📌 D. Edge cases
   - ছোট ও বড় screen, empty content, দীর্ঘ content এবং nested layout-এ পরীক্ষা করুন।
   - Unbounded constraints, overflow এবং accessibility বিবেচনা করুন।

📌 G. Important Related Widgets / APIs:
   - ShrinkWrap, NeverScrollableScrollPhysics, BuildContext, LayoutBuilder, StatefulWidget
   - Padding
   - SizedBox
   - Center
   - LayoutBuilder

📌 H. Practice Tasks:
   1. Section 1-এর উদাহরণটি রান করে ShrinkWrap-এর মূল কাজ নিজের ভাষায় লিখুন।
   2. Section 1-এ ব্যবহৃত প্রতিটি named argument আলাদা করে পরিবর্তন করুন।
   3. একই উদাহরণ ছোট ও বড় screen-এ পরীক্ষা করুন।
   4. উপযুক্ত parent widget দিয়ে nesting পরিবর্তন করে ফলাফল তুলনা করুন।
   5. Empty, long এবং boundary-case input দিয়ে পরীক্ষা করুন।
   6. প্রযোজ্য হলে state, callback বা controller lifecycle যাচাই করুন।
   7. বাস্তব application-এর একটি ছোট use case তৈরি করুন এবং accessibility/performance পরীক্ষা করুন।

================================================================================
*/
