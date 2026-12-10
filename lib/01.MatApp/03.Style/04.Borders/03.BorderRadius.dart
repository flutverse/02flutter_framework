// File: 03.BorderRadius.dart
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('03.BorderRadius Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Container(
          width: 240,
          height: 140,
          decoration: BoxDecoration(
            color: Colors.deepPurple.shade50,
            border: Border.all(color: Colors.deepPurple, width: 3),
            borderRadius: BorderRadius.circular(24),
          ),
          child: const Center(child: Text("Border")),
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 Section 2: লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget Focused Explanation)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 Container ]

📌 BorderRadius-এর মূল কাজ ও ভূমিকা (Purpose of BorderRadius):
1. উদ্দেশ্য (Purpose):
   - বক্সের কোণার ব dedicated (corner rounding)।
   - BorderRadius.circular, BorderRadius.only, BorderRadius.all, BorderRadius.zero এর মাধ্যমে কোণ ব dedicated করা।

2. প্যারামিটার ম্যাপিং (Parameter Mapping):
   - radius: বর্ডার রেডিয়াস (double, radius size)।
   - topLeft, topRight, bottomLeft, bottomRight: প্রতিটি কোণের জন্য আলাদা radius (BorderRadius.only)।
================================================================================
*/

/*
================================================================================
Section 3: BorderRadius – ALL PROPERTIES WITH DEFAULT VALUES
================================================================================
- r: double = 0.0  (values: any positive double)
- topLeft: double = 0.0  (values: any positive double)
- topRight: double = 0.0  (values: any positive double)
- bottomLeft: double = 0.0  (values: any positive double)
- bottomRight: double = 0.0  (values: any positive double)
- const.zero: BorderRadius = BorderRadius.zero  (values: all corners 0)
- const.all: BorderRadius = BorderRadius.all(16.0)  (values: all corners same radius)
================================================================================
*/

/*
================================================================================
Section 4: BorderSide – ALL MAIN PROPERTIES WITH DEFAULT VALUES
================================================================================
- color: Color? = null  (values: any Color or null)
- width: double? = null  (values: any double or null)
- style: BorderStyle? = null  (values: BorderStyle.solid, .dashed, .dotted, .double, .inset, .outset, .ridge, .groove, .doubleDashed)
================================================================================
*/

/*
================================================================================
Section 5: EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================
🔗 Related Widgets: BorderRadius, Border, Container, BoxDecoration, CircleBorder, StadiumBorder, BeveledRectBorder, ContinuousRectBorder
📝 Practice Tasks:
1. BorderRadius.circular(20.0) দিয়ে বক্সের কোণ ব dedicated করুন।
2. BorderRadius.only(topLeft: 10.0, bottomRight: 20.0) ব্যবহার করে প্রতিটি কোণ আলাদা করুন।
3. BorderRadius.all(16.0) ব্যবহার করুন যাতে সমস্ত কোণ একইradius থাকে।
💡 Snippet:
```dart
BoxDecoration(
  borderRadius: BorderRadius.circular(24.0),
  border: Border.all(color: Colors.blue, width: 2.0),
)
```
================================================================================
*/

/*
================================================================================
🇧🇩 2. লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Topic: BorderRadius)
================================================================================

📌 উইজেটটির অবস্থান (Widget Hierarchy):
   MaterialApp ➔ Scaffold ➔ ... ➔ [ 🎯 BorderRadius ]

📌 BorderRadius-এর মূল কাজ ও ভূমিকা (Purpose & Role):

1. উদ্দেশ্য (Purpose):
   - BorderRadius কী সমস্যা সমাধান করে এবং Flutter UI-তে কোথায় ব্যবহার হয় তা বোঝা।
   - প্রয়োজনীয় parent/child constraints, layout বা interaction-এর সঙ্গে এর সম্পর্ক বোঝা।
   - সাধারণ ব্যবহার, গুরুত্বপূর্ণ configuration এবং edge case শনাক্ত করা।

2. প্যারামিটার / কনফিগারেশন ম্যাপিং (Parameter Mapping):
   - `File`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `package`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `backgroundColor`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `foregroundColor`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `width`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `height`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `decoration`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `color`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `border`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `borderRadius`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `radius`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `bottomRight`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।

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
   - BorderRadius-এর উদ্দেশ্য ও সঠিক ব্যবহারের ক্ষেত্র ব্যাখ্যা করতে পারা।
   - Section 1-এর runnable example থেকে গুরুত্বপূর্ণ configuration শনাক্ত করা।
   - Parent constraints, state এবং lifecycle-এর প্রভাব বুঝতে পারা।
   - বাস্তব responsive application-এ উপযুক্তভাবে ব্যবহার করতে পারা。

================================================================================
🇧🇩 3. BORDERRADIUS – API / CONFIGURATION REFERENCE
================================================================================

BorderRadius:
  // 1. File: এই ফাইলে ব্যবহৃত named argument
  // 2. package: এই ফাইলে ব্যবহৃত named argument
  // 3. backgroundColor: এই ফাইলে ব্যবহৃত named argument
  // 4. foregroundColor: এই ফাইলে ব্যবহৃত named argument
  // 5. width: এই ফাইলে ব্যবহৃত named argument
  // 6. height: এই ফাইলে ব্যবহৃত named argument
  // 7. decoration: এই ফাইলে ব্যবহৃত named argument
  // 8. color: এই ফাইলে ব্যবহৃত named argument
  // 9. border: এই ফাইলে ব্যবহৃত named argument
  // 10. borderRadius: এই ফাইলে ব্যবহৃত named argument
  // 11. radius: এই ফাইলে ব্যবহৃত named argument
  // 12. bottomRight: এই ফাইলে ব্যবহৃত named argument
  // 13. r: এই ফাইলে ব্যবহৃত named argument
  // 14. values: এই ফাইলে ব্যবহৃত named argument

  // নোট:
  // উপরের তালিকাটি এই ফাইলে শনাক্ত হওয়া configuration-কে নির্দেশ করে।
  // এটি Flutter SDK-এর সম্পূর্ণ constructor signature দাবি করে না।
  // Required positional arguments, inherited members এবং version-specific
  // parameters জানতে সংশ্লিষ্ট Flutter API documentation দেখুন।

================================================================================
🇧🇩 4. RELATED CONFIGURATION CLASS – BOXDECORATION
================================================================================

BoxDecoration:
  // এই ফাইলে শনাক্ত companion/configuration type: BoxDecoration
  // এর property set সংশ্লিষ্ট SDK class-এর উপর নির্ভরশীল।
  // সাধারণত style, behavior, controller, delegate বা theme class
  // মূল widget/topic-এর আচরণ কনফিগার করে।
  // Section 1-এ companion object থাকলে সেটির property-গুলো পরিবর্তন করে পরীক্ষা করুন。

================================================================================
🇧🇩 5. EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================

📌 A. Basic use
   - `BorderRadius`-এর মূল ব্যবহার এই ফাইলের Section 1-এর runnable example-এ দেখানো হয়েছে।
   - প্রথমে সেই উদাহরণে ব্যবহৃত minimum configuration দিয়ে শুরু করুন।

📌 B. Configuration practice
   - Section 1-এ ব্যবহৃত `File, package, backgroundColor, foregroundColor, width` configuration একবারে একটি করে পরিবর্তন করুন।
   - প্রতিটি পরিবর্তনের পর UI/layout/interaction-এর ফলাফল পর্যবেক্ষণ করুন।

📌 C. Parent-child / lifecycle practice
   - একই widget-কে `Padding`, `Center`, `SizedBox` বা উপযুক্ত parent-এর মধ্যে রেখে আচরণ তুলনা করুন।
   - Controller বা callback থাকলে lifecycle এবং rebuild পর্যবেক্ষণ করুন।

📌 D. Edge cases
   - ছোট ও বড় screen, empty content, দীর্ঘ content এবং nested layout-এ পরীক্ষা করুন।
   - Unbounded constraints, overflow এবং accessibility বিবেচনা করুন।

📌 G. Important Related Widgets / APIs:
   - BorderRadius, BoxDecoration, BuildContext, LayoutBuilder, StatefulWidget
   - Padding
   - SizedBox
   - Center
   - LayoutBuilder

📌 H. Practice Tasks:
   1. Section 1-এর উদাহরণটি রান করে BorderRadius-এর মূল কাজ নিজের ভাষায় লিখুন।
   2. Section 1-এ ব্যবহৃত প্রতিটি named argument আলাদা করে পরিবর্তন করুন।
   3. একই উদাহরণ ছোট ও বড় screen-এ পরীক্ষা করুন।
   4. উপযুক্ত parent widget দিয়ে nesting পরিবর্তন করে ফলাফল তুলনা করুন।
   5. Empty, long এবং boundary-case input দিয়ে পরীক্ষা করুন।
   6. প্রযোজ্য হলে state, callback বা controller lifecycle যাচাই করুন।
   7. বাস্তব application-এর একটি ছোট use case তৈরি করুন এবং accessibility/performance পরীক্ষা করুন।

================================================================================
*/
