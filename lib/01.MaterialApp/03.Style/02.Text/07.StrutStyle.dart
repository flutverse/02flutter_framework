// File: 07.StrutStyle.dart
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('07.StrutStyle Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: RichText(
          strutStyle: const StrutStyle(forceStrutHeight: true, leading: 0.5),
          text: const TextSpan(
            text: 'Line one\nLine two',
            style: TextStyle(fontSize: 24),
          ),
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
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 RichText ]

📌 StrutStyle-এর মূল কাজ ও ভূমিকা (Purpose of StrutStyle):
1. উদ্দেশ্য (Purpose):
   - টেক্সট লাইনের মধ্যে ugyan.weighted vertical spacing বজায় রাখা।
   - বিভিন্ন ফন্ট সাইজের টেক্সট থাকলেও লাইনস্পেসিং এক schaffen করা।

2. প্যারামিটার ম্যাপিং (Parameter Mapping):
   - forceStrutHeight: বাধ্যতামূলকভাবে স্ট্রাটের উচ্চতা প্রয়োগ করবে কিনা।
   - leading: লাইন 사이의 অতিরিক্ত গ্যাপ (ঋণাত্মক হয়ে যেতে পারে)।
   - leadingRatio: ফন্ট সাইজের ওপর ভিত্তি করে leading অনুপात।
   - strutEnabled: স্ট্রাট সক্রিয় নয়।
   - minHeight: সর্বনিম্ম লাইন উচ্চতা।
   - fullLeading: পূর্ণ লিডিং দেবে কিনা।
   - placement: সুপার্ড / সাবস্ক্রিপ্ট প্লেসমেন্ট (Apex/Above/Below/StrutTop/StrutBottom)।
================================================================================
*/

/*
================================================================================
Section 3: StrutStyle – ALL PROPERTIES WITH DEFAULT VALUES
================================================================================
- forceStrutHeight: bool = false  (values: true, false)
- leading: double = 0.0  (values: any double, can be negative)
- leadingRatio: double = 0.0  (values: 0.0-1.0 typically)
- strutEnabled: bool = true  (values: true, false)
- minHeight: double? = null  (values: any positive double or null)
- fullLeading: bool = false  (values: true, false)
- placement: StrutPlacement = StrutPlacement.all  (values: StrutPlacement.none, .all, .above, .below, .apex, .percentageLine)
================================================================================
*/

/*
================================================================================
Section 4: TextStyle – ALL MAIN PROPERTIES WITH DEFAULT VALUES
================================================================================
- inherit: bool = true
- color: Color? = null
- fontSize: double? = null
- fontWeight: FontWeight? = null
- fontStyle: FontStyle? = null
- letterSpacing: double? = null
- strutStyle: StrutStyle? = null  (values: any StrutStyle or null)
- decoration: TextDecoration? = null
- decorationColor: Color? = null
- decorationStyle: TextDecorationStyle? = null
- decorationThickness: double? = null
- backgroundColor: Color? = null
- shadows: List<Shadow>? = null
- height: double? = null
- locale: Locale? = null
- fontFamily: String? = null
- transform: TextTransform? = null
================================================================================
*/

/*
================================================================================
Section 5: EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================
🔗 Related Widgets: RichText, Text, TextStyle, TextSpan, DefaultTextStyle
📝 Practice Tasks:
1. forceStrutHeight: true দিয়ে লাইনস্পেসিং এক schaffen করুন।
2. leading: 4.0 দিয়ে লাইনের মধ্যে ওয়ার্ড গ্যাপ বাড়ান।
3. minHeight সেট করে সর্বনিম্ম লাইন উচ্চতা নিশ্চিত করুন।
💡 Snippet:
```dart
StrutStyle(forceStrutHeight: true, leading: 2.0, minHeight: 1.5)
```
================================================================================
*/

/*
================================================================================
🇧🇩 2. লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Topic: StrutStyle)
================================================================================

📌 উইজেটটির অবস্থান (Widget Hierarchy):
   MaterialApp ➔ Scaffold ➔ ... ➔ [ 🎯 StrutStyle ]

📌 StrutStyle-এর মূল কাজ ও ভূমিকা (Purpose & Role):

1. উদ্দেশ্য (Purpose):
   - StrutStyle কী সমস্যা সমাধান করে এবং Flutter UI-তে কোথায় ব্যবহার হয় তা বোঝা।
   - প্রয়োজনীয় parent/child constraints, layout বা interaction-এর সঙ্গে এর সম্পর্ক বোঝা।
   - সাধারণ ব্যবহার, গুরুত্বপূর্ণ configuration এবং edge case শনাক্ত করা।

2. প্যারামিটার / কনফিগারেশন ম্যাপিং (Parameter Mapping):
   - `File`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `package`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `backgroundColor`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `foregroundColor`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `text`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `style`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `fontSize`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `strutStyle`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `forceStrutHeight`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `leading`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `leadingRatio`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `strutEnabled`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।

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
   - StrutStyle-এর উদ্দেশ্য ও সঠিক ব্যবহারের ক্ষেত্র ব্যাখ্যা করতে পারা।
   - Section 1-এর runnable example থেকে গুরুত্বপূর্ণ configuration শনাক্ত করা।
   - Parent constraints, state এবং lifecycle-এর প্রভাব বুঝতে পারা।
   - বাস্তব responsive application-এ উপযুক্তভাবে ব্যবহার করতে পারা。

================================================================================
🇧🇩 3. STRUTSTYLE – API / CONFIGURATION REFERENCE
================================================================================

StrutStyle:
  // 1. File: এই ফাইলে ব্যবহৃত named argument
  // 2. package: এই ফাইলে ব্যবহৃত named argument
  // 3. backgroundColor: এই ফাইলে ব্যবহৃত named argument
  // 4. foregroundColor: এই ফাইলে ব্যবহৃত named argument
  // 5. text: এই ফাইলে ব্যবহৃত named argument
  // 6. style: এই ফাইলে ব্যবহৃত named argument
  // 7. fontSize: এই ফাইলে ব্যবহৃত named argument
  // 8. strutStyle: এই ফাইলে ব্যবহৃত named argument
  // 9. forceStrutHeight: এই ফাইলে ব্যবহৃত named argument
  // 10. leading: এই ফাইলে ব্যবহৃত named argument
  // 11. leadingRatio: এই ফাইলে ব্যবহৃত named argument
  // 12. strutEnabled: এই ফাইলে ব্যবহৃত named argument
  // 13. minHeight: এই ফাইলে ব্যবহৃত named argument
  // 14. fullLeading: এই ফাইলে ব্যবহৃত named argument

  // নোট:
  // উপরের তালিকাটি এই ফাইলে শনাক্ত হওয়া configuration-কে নির্দেশ করে।
  // এটি Flutter SDK-এর সম্পূর্ণ constructor signature দাবি করে না।
  // Required positional arguments, inherited members এবং version-specific
  // parameters জানতে সংশ্লিষ্ট Flutter API documentation দেখুন।

================================================================================
🇧🇩 4. RELATED CONFIGURATION CLASS – STRUTSTYLE
================================================================================

StrutStyle:
  // এই ফাইলে শনাক্ত companion/configuration type: StrutStyle
  // এর property set সংশ্লিষ্ট SDK class-এর উপর নির্ভরশীল।
  // সাধারণত style, behavior, controller, delegate বা theme class
  // মূল widget/topic-এর আচরণ কনফিগার করে।
  // Section 1-এ companion object থাকলে সেটির property-গুলো পরিবর্তন করে পরীক্ষা করুন。

================================================================================
🇧🇩 5. EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================

📌 A. Basic use
   - `StrutStyle`-এর মূল ব্যবহার এই ফাইলের Section 1-এর runnable example-এ দেখানো হয়েছে।
   - প্রথমে সেই উদাহরণে ব্যবহৃত minimum configuration দিয়ে শুরু করুন।

📌 B. Configuration practice
   - Section 1-এ ব্যবহৃত `File, package, backgroundColor, foregroundColor, text` configuration একবারে একটি করে পরিবর্তন করুন।
   - প্রতিটি পরিবর্তনের পর UI/layout/interaction-এর ফলাফল পর্যবেক্ষণ করুন।

📌 C. Parent-child / lifecycle practice
   - একই widget-কে `Padding`, `Center`, `SizedBox` বা উপযুক্ত parent-এর মধ্যে রেখে আচরণ তুলনা করুন।
   - Controller বা callback থাকলে lifecycle এবং rebuild পর্যবেক্ষণ করুন।

📌 D. Edge cases
   - ছোট ও বড় screen, empty content, দীর্ঘ content এবং nested layout-এ পরীক্ষা করুন।
   - Unbounded constraints, overflow এবং accessibility বিবেচনা করুন।

📌 G. Important Related Widgets / APIs:
   - StrutStyle, StrutStyle, BuildContext, LayoutBuilder, StatefulWidget
   - Padding
   - SizedBox
   - Center
   - LayoutBuilder

📌 H. Practice Tasks:
   1. Section 1-এর উদাহরণটি রান করে StrutStyle-এর মূল কাজ নিজের ভাষায় লিখুন।
   2. Section 1-এ ব্যবহৃত প্রতিটি named argument আলাদা করে পরিবর্তন করুন।
   3. একই উদাহরণ ছোট ও বড় screen-এ পরীক্ষা করুন।
   4. উপযুক্ত parent widget দিয়ে nesting পরিবর্তন করে ফলাফল তুলনা করুন।
   5. Empty, long এবং boundary-case input দিয়ে পরীক্ষা করুন।
   6. প্রযোজ্য হলে state, callback বা controller lifecycle যাচাই করুন।
   7. বাস্তব application-এর একটি ছোট use case তৈরি করুন এবং accessibility/performance পরীক্ষা করুন।

================================================================================
*/
