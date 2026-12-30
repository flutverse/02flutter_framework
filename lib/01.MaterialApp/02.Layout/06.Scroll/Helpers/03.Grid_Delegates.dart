// File: 03.Grid_Delegates.dart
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
        home: const GridDelegatesDemo(),
      );
}

class GridDelegatesDemo extends StatelessWidget {
  const GridDelegatesDemo({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(
          title: const Text('03.Grid Delegates Practice'),
          backgroundColor: Colors.deepPurple,
          foregroundColor: Colors.white,
        ),
        body: ListView(
          children: <Widget>[
            const Padding(
              padding: EdgeInsets.all(8),
              child: Text('FixedCrossAxisCount (3 columns)',
                  style: TextStyle(fontWeight: FontWeight.bold)),
            ),
            SizedBox(
              height: 260,
              child: GridView(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  // 🏷️ crossAxisCount: প্রতি row-এ column সংখ্যা
                  // 🔹 Default: (required)
                  // 📋 Values: 2, 3, 4, ...
                  crossAxisCount: 3,
                  // 🏷️ mainAxisSpacing: row-গুলোর মধ্যে দূরত্ব
                  // 🔹 Default: 0.0
                  // 📋 Values: 0.0 - 16.0
                  mainAxisSpacing: 8,
                  // 🏷️ crossAxisSpacing: column-গুলোর মধ্যে দূরত্ব
                  // 🔹 Default: 0.0
                  // 📋 Values: 0.0 - 16.0
                  crossAxisSpacing: 8,
                  // 🏷️ childAspectRatio: width/height ratio
                  // 🔹 Default: 1.0
                  // 📋 Values: 0.5 - 2.0
                  childAspectRatio: 1.0,
                ),
                children: List.generate(
                  9,
                  (i) => Container(
                    color: Colors.deepPurple.shade100,
                    child: Center(child: Text('Item $i')),
                  ),
                ),
              ),
            ),
            const Padding(
              padding: EdgeInsets.all(8),
              child: Text('MaxCrossAxisExtent (max 120px)',
                  style: TextStyle(fontWeight: FontWeight.bold)),
            ),
            SizedBox(
              height: 260,
              child: GridView(
                gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                  // 🏷️ maxCrossAxisExtent: প্রতিটি item-এর সর্বোচ্চ width
                  // 🔹 Default: (required)
                  // 📋 Values: 100.0, 120.0, 200.0
                  maxCrossAxisExtent: 120,
                  mainAxisSpacing: 8,
                  crossAxisSpacing: 8,
                  childAspectRatio: 1.0,
                ),
                children: List.generate(
                  9,
                  (i) => Container(
                    color: Colors.teal.shade100,
                    child: Center(child: Text('Item $i')),
                  ),
                ),
              ),
            ),
          ],
        ),
      );
}

/*
================================================================================
Section 2: লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: SliverGridDelegate)
================================================================================

📌 উইজেটটির অবস্থান (Widget Hierarchy):
   MaterialApp ➔ Scaffold ➔ ListView ➔ [ 🎯 GridView (gridDelegate) ]

📌 SliverGridDelegate-এর মূল কাজ ও ভূমিকা (Purpose & Role):

1. উদ্দেশ্য (Purpose):
   - GridView-এর layout (column count / max extent) নির্ধারণ করে।
   - দুটি concrete implementation: WithFixedCrossAxisCount এবং WithMaxCrossAxisExtent।

2. প্যারামিটার ম্যাপিং (Parameter Mapping):
   - SliverGridDelegateWithFixedCrossAxisCount: crossAxisCount দিয়ে নির্দিষ্ট column সংখ্যা।
   - SliverGridDelegateWithMaxCrossAxisExtent: maxCrossAxisExtent দিয়ে সর্বোচ্চ item width, column সংখ্যা auto।

3. প্রধান বৈশিষ্ট্য (Key Features):
   - mainAxisSpacing, crossAxisSpacing, childAspectRatio সব delegate-এ আছে।
   - responsive layout এর জন্য WithMaxCrossAxisExtent ভাল।

4. Child Relationship:
   - GridView.gridDelegate property-এ ব্যবহৃত।

5. State Management:
   - নিজে state রাখে না।

6. গুরুত্বপূর্ণ বিষয়:
   - childAspectRatio = width/height। 1.0 = square।
   - mainAxisExtent দিয়ে fixed height সেট করা যায় (newer API)।

📌 শেখার লক্ষ্য (Learning Objectives):
   - দুটি delegate-এর পার্থক্য বোঝা।
   - responsive grid তৈরি করা।
================================================================================
*/

/*
================================================================================
Section 3: SliverGridDelegateWithFixedCrossAxisCount – ALL PROPERTIES WITH DEFAULT VALUES
================================================================================
SliverGridDelegateWithFixedCrossAxisCount(
  crossAxisCount: (required) int,        // default: none
  mainAxisSpacing: 0.0,                 // default: 0.0
  crossAxisSpacing: 0.0,                // default: 0.0
  childAspectRatio: 1.0,                // default: 1.0
  mainAxisExtent: null,                 // default: null (auto from aspect ratio)
)

================================================================================
*/

/*
================================================================================
Section 4: SliverGridDelegateWithMaxCrossAxisExtent – ALL MAIN PROPERTIES WITH DEFAULT VALUES
================================================================================
SliverGridDelegateWithMaxCrossAxisExtent(
  maxCrossAxisExtent: (required) double, // default: none
  mainAxisSpacing: 0.0,                 // default: 0.0
  crossAxisSpacing: 0.0,                // default: 0.0
  childAspectRatio: 1.0,                // default: 1.0
  mainAxisExtent: null,                 // default: null
)

================================================================================
*/

/*
================================================================================
Section 5: EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================

A. Responsive grid (screen resize টেস্ট করুন):
   GridView(
     gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
       maxCrossAxisExtent: 200,
     ),
     children: [...],
   )

B. ⚠️ crossAxisCount 0 বা negative দিলে error।

📌 Related Widgets:
   - GridView, CustomScrollView, SliverGrid

📌 Practice Tasks:
   1. Fixed count grid তৈরি করুন।
   2. Max extent grid তৈরি করুন এবং screen resize টেস্ট করুন।
   3. childAspectRatio পরিবর্তন করে দেখুন।
   4. mainAxisExtent দিয়ে fixed height সেট করুন।

================================================================================
*/

/*
================================================================================
🇧🇩 2. লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Topic: Grid Delegates)
================================================================================

📌 উইজেটটির অবস্থান (Widget Hierarchy):
   MaterialApp ➔ Scaffold ➔ ... ➔ [ 🎯 Grid Delegates ]

📌 Grid Delegates-এর মূল কাজ ও ভূমিকা (Purpose & Role):

1. উদ্দেশ্য (Purpose):
   - Grid Delegates কী সমস্যা সমাধান করে এবং Flutter UI-তে কোথায় ব্যবহার হয় তা বোঝা।
   - প্রয়োজনীয় parent/child constraints, layout বা interaction-এর সঙ্গে এর সম্পর্ক বোঝা।
   - সাধারণ ব্যবহার, গুরুত্বপূর্ণ configuration এবং edge case শনাক্ত করা।

2. প্যারামিটার / কনফিগারেশন ম্যাপিং (Parameter Mapping):
   - `File`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `package`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `backgroundColor`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `foregroundColor`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `padding`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `style`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `fontWeight`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `height`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `gridDelegate`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `crossAxisCount`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `Default`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `Values`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।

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
   - Grid Delegates-এর উদ্দেশ্য ও সঠিক ব্যবহারের ক্ষেত্র ব্যাখ্যা করতে পারা।
   - Section 1-এর runnable example থেকে গুরুত্বপূর্ণ configuration শনাক্ত করা।
   - Parent constraints, state এবং lifecycle-এর প্রভাব বুঝতে পারা।
   - বাস্তব responsive application-এ উপযুক্তভাবে ব্যবহার করতে পারা。

================================================================================
🇧🇩 3. GRID DELEGATES – API / CONFIGURATION REFERENCE
================================================================================

Grid Delegates:
  // 1. File: এই ফাইলে ব্যবহৃত named argument
  // 2. package: এই ফাইলে ব্যবহৃত named argument
  // 3. backgroundColor: এই ফাইলে ব্যবহৃত named argument
  // 4. foregroundColor: এই ফাইলে ব্যবহৃত named argument
  // 5. padding: এই ফাইলে ব্যবহৃত named argument
  // 6. style: এই ফাইলে ব্যবহৃত named argument
  // 7. fontWeight: এই ফাইলে ব্যবহৃত named argument
  // 8. height: এই ফাইলে ব্যবহৃত named argument
  // 9. gridDelegate: এই ফাইলে ব্যবহৃত named argument
  // 10. crossAxisCount: এই ফাইলে ব্যবহৃত named argument
  // 11. Default: এই ফাইলে ব্যবহৃত named argument
  // 12. Values: এই ফাইলে ব্যবহৃত named argument
  // 13. mainAxisSpacing: এই ফাইলে ব্যবহৃত named argument
  // 14. crossAxisSpacing: এই ফাইলে ব্যবহৃত named argument

  // নোট:
  // উপরের তালিকাটি এই ফাইলে শনাক্ত হওয়া configuration-কে নির্দেশ করে।
  // এটি Flutter SDK-এর সম্পূর্ণ constructor signature দাবি করে না।
  // Required positional arguments, inherited members এবং version-specific
  // parameters জানতে সংশ্লিষ্ট Flutter API documentation দেখুন।

================================================================================
🇧🇩 4. RELATED CONFIGURATION CLASS – TEXTSTYLE
================================================================================

TextStyle:
  // এই ফাইলে শনাক্ত companion/configuration type: TextStyle
  // এর property set সংশ্লিষ্ট SDK class-এর উপর নির্ভরশীল।
  // সাধারণত style, behavior, controller, delegate বা theme class
  // মূল widget/topic-এর আচরণ কনফিগার করে।
  // Section 1-এ companion object থাকলে সেটির property-গুলো পরিবর্তন করে পরীক্ষা করুন。

================================================================================
🇧🇩 5. EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================

📌 A. Basic use
   - `Grid Delegates`-এর মূল ব্যবহার এই ফাইলের Section 1-এর runnable example-এ দেখানো হয়েছে।
   - প্রথমে সেই উদাহরণে ব্যবহৃত minimum configuration দিয়ে শুরু করুন।

📌 B. Configuration practice
   - Section 1-এ ব্যবহৃত `File, package, backgroundColor, foregroundColor, padding` configuration একবারে একটি করে পরিবর্তন করুন।
   - প্রতিটি পরিবর্তনের পর UI/layout/interaction-এর ফলাফল পর্যবেক্ষণ করুন।

📌 C. Parent-child / lifecycle practice
   - একই widget-কে `Padding`, `Center`, `SizedBox` বা উপযুক্ত parent-এর মধ্যে রেখে আচরণ তুলনা করুন।
   - Controller বা callback থাকলে lifecycle এবং rebuild পর্যবেক্ষণ করুন।

📌 D. Edge cases
   - ছোট ও বড় screen, empty content, দীর্ঘ content এবং nested layout-এ পরীক্ষা করুন।
   - Unbounded constraints, overflow এবং accessibility বিবেচনা করুন।

📌 G. Important Related Widgets / APIs:
   - Grid Delegates, TextStyle, BuildContext, LayoutBuilder, StatefulWidget
   - Padding
   - SizedBox
   - Center
   - LayoutBuilder

📌 H. Practice Tasks:
   1. Section 1-এর উদাহরণটি রান করে Grid Delegates-এর মূল কাজ নিজের ভাষায় লিখুন।
   2. Section 1-এ ব্যবহৃত প্রতিটি named argument আলাদা করে পরিবর্তন করুন।
   3. একই উদাহরণ ছোট ও বড় screen-এ পরীক্ষা করুন।
   4. উপযুক্ত parent widget দিয়ে nesting পরিবর্তন করে ফলাফল তুলনা করুন।
   5. Empty, long এবং boundary-case input দিয়ে পরীক্ষা করুন।
   6. প্রযোজ্য হলে state, callback বা controller lifecycle যাচাই করুন।
   7. বাস্তব application-এর একটি ছোট use case তৈরি করুন এবং accessibility/performance পরীক্ষা করুন।

================================================================================
*/
