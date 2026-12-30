// File: 02.LayoutBuilder.dart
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
            title: const Text('02.LayoutBuilder Practice'),
            backgroundColor: Colors.deepPurple,
            foregroundColor: Colors.white,
          ),
          body: Center(
            child: LayoutBuilder(
              builder: (context, constraints) =>
                  Text("maxWidth: ${constraints.maxWidth.toStringAsFixed(0)}"),
            ),
          ),
        ),
      );
}

/*
================================================================================
Section 2: লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: LayoutBuilder)
================================================================================

📌 উইজেটটির অবস্থান (Widget Hierarchy):
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 LayoutBuilder ]

📌 LayoutBuilder-এর মূল কাজ ও ভূমিকা (Purpose & Role):

1. উদ্দেশ্য (Purpose):
   - Parent constraints অনুযায়ী responsive child তৈরি করা।
   - BoxConstraints companion class ব্যবহার করে sizing info পাওয়া যায়।

2. প্যারামিটার ম্যাপিং (Parameter Mapping):
   - builder: (context, constraints) → Widget
   - constraints: BoxConstraints (minWidth, maxWidth, minHeight, maxHeight)

3. প্রধান বৈশিষ্ট্য (Key Features):
   - Parent-এর constraints পরিবর্তন হলে rebuild হয়।
   - MediaQuery থেকে আলাদা — parent layout constraints পড়ে।

4. Child Relationship:
   - LayoutBuilder একটি single-child widget (builder pattern)।

5. State Management:
   - নিজে state রাখে না।

6. গুরুত্বপূর্ণ বিষয় (Important):
   - ⚠️ builder-এর ভেতরে constraints ব্যবহার করে responsive breakpoint করুন।

📌 শেখার লক্ষ্য (Learning Objectives):
   - LayoutBuilder builder pattern বুঝতে পারা।
   - BoxConstraints companion জানা।
================================================================================
*/

/*
================================================================================
Section 3: LayoutBuilder – ALL PROPERTIES WITH DEFAULT VALUES
================================================================================

LayoutBuilder constructor:

  LayoutBuilder({
    Key? key,
    required LayoutWidgetBuilder builder,
  })

📋 Properties:
  key     → Key? (default: null)
  builder → LayoutWidgetBuilder (required) // (context, constraints) => Widget

📋 ব্যবহার (Usage):
  LayoutBuilder(
    builder: (context, constraints) =>
      Text("maxWidth: ${constraints.maxWidth}"),
  )

Default: builder required।
================================================================================
*/

/*
================================================================================
Section 4: BoxConstraints (companion) – ALL MAIN PROPERTIES WITH DEFAULT VALUES
================================================================================

class BoxConstraints {
  final double minWidth;
  final double maxWidth;
  final double minHeight;
  final double maxHeight;
}

📋 Properties / Methods:
  constraints.minWidth / maxWidth / minHeight / maxHeight
  constraints.biggest     // Size(maxWidth, maxHeight)
  constraints.smallest    // Size(minWidth, minHeight)
  constraints.hasBoundedWidth / hasBoundedHeight
  constraints.isTight     // minWidth==maxWidth && minHeight==maxHeight
  constraints.constrain(Size) // clamp size
  constraints.copyWith(...)

📋 ব্যবহার (Usage):
  if (constraints.maxWidth > 600) { /* tablet */ } else { /* phone */ }

⚠️ unbounded constraints (maxWidth = double.infinity) handle করুন।
================================================================================
*/

/*
================================================================================
Section 5: EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================

A. Responsive breakpoint:
   LayoutBuilder(
     builder: (context, c) {
       if (c.maxWidth > 800) return DesktopLayout();
       if (c.maxWidth > 600) return TabletLayout();
       return MobileLayout();
     },
   )

B. ⚠️ constraints.biggest ব্যবহার করে available size জানুন।

📌 Related:
   - LayoutBuilder, BoxConstraints, MediaQuery

📌 Practice Tasks:
   1. Breakpoint অনুযায়ী layout বদলান।
   2. constraints প্রিন্ট করুন।
   3. Nested LayoutBuilder ব্যবহার করুন।
================================================================================
*/

/*
================================================================================
🇧🇩 2. লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Topic: LayoutBuilder)
================================================================================

📌 উইজেটটির অবস্থান (Widget Hierarchy):
   MaterialApp ➔ Scaffold ➔ ... ➔ [ 🎯 LayoutBuilder ]

📌 LayoutBuilder-এর মূল কাজ ও ভূমিকা (Purpose & Role):

1. উদ্দেশ্য (Purpose):
   - LayoutBuilder কী সমস্যা সমাধান করে এবং Flutter UI-তে কোথায় ব্যবহার হয় তা বোঝা।
   - প্রয়োজনীয় parent/child constraints, layout বা interaction-এর সঙ্গে এর সম্পর্ক বোঝা।
   - সাধারণ ব্যবহার, গুরুত্বপূর্ণ configuration এবং edge case শনাক্ত করা।

2. প্যারামিটার / কনফিগারেশন ম্যাপিং (Parameter Mapping):
   - `File`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `package`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `backgroundColor`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `foregroundColor`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `builder`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `maxWidth`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `Widget`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `constraints`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `Relationship`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `Management`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `constructor`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `Properties`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।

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
   - LayoutBuilder-এর উদ্দেশ্য ও সঠিক ব্যবহারের ক্ষেত্র ব্যাখ্যা করতে পারা।
   - Section 1-এর runnable example থেকে গুরুত্বপূর্ণ configuration শনাক্ত করা।
   - Parent constraints, state এবং lifecycle-এর প্রভাব বুঝতে পারা।
   - বাস্তব responsive application-এ উপযুক্তভাবে ব্যবহার করতে পারা。

================================================================================
🇧🇩 3. LAYOUTBUILDER – API / CONFIGURATION REFERENCE
================================================================================

LayoutBuilder:
  // 1. File: এই ফাইলে ব্যবহৃত named argument
  // 2. package: এই ফাইলে ব্যবহৃত named argument
  // 3. backgroundColor: এই ফাইলে ব্যবহৃত named argument
  // 4. foregroundColor: এই ফাইলে ব্যবহৃত named argument
  // 5. builder: এই ফাইলে ব্যবহৃত named argument
  // 6. maxWidth: এই ফাইলে ব্যবহৃত named argument
  // 7. Widget: এই ফাইলে ব্যবহৃত named argument
  // 8. constraints: এই ফাইলে ব্যবহৃত named argument
  // 9. Relationship: এই ফাইলে ব্যবহৃত named argument
  // 10. Management: এই ফাইলে ব্যবহৃত named argument
  // 11. constructor: এই ফাইলে ব্যবহৃত named argument
  // 12. Properties: এই ফাইলে ব্যবহৃত named argument
  // 13. default: এই ফাইলে ব্যবহৃত named argument
  // 14. Default: এই ফাইলে ব্যবহৃত named argument

  // নোট:
  // উপরের তালিকাটি এই ফাইলে শনাক্ত হওয়া configuration-কে নির্দেশ করে।
  // এটি Flutter SDK-এর সম্পূর্ণ constructor signature দাবি করে না।
  // Required positional arguments, inherited members এবং version-specific
  // parameters জানতে সংশ্লিষ্ট Flutter API documentation দেখুন।

================================================================================
🇧🇩 4. RELATED CONFIGURATION CLASS – BOXCONSTRAINTS
================================================================================

BoxConstraints:
  // এই ফাইলে শনাক্ত companion/configuration type: BoxConstraints
  // এর property set সংশ্লিষ্ট SDK class-এর উপর নির্ভরশীল।
  // সাধারণত style, behavior, controller, delegate বা theme class
  // মূল widget/topic-এর আচরণ কনফিগার করে।
  // Section 1-এ companion object থাকলে সেটির property-গুলো পরিবর্তন করে পরীক্ষা করুন。

================================================================================
🇧🇩 5. EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================

📌 A. Basic use
   - `LayoutBuilder`-এর মূল ব্যবহার এই ফাইলের Section 1-এর runnable example-এ দেখানো হয়েছে।
   - প্রথমে সেই উদাহরণে ব্যবহৃত minimum configuration দিয়ে শুরু করুন।

📌 B. Configuration practice
   - Section 1-এ ব্যবহৃত `File, package, backgroundColor, foregroundColor, builder` configuration একবারে একটি করে পরিবর্তন করুন।
   - প্রতিটি পরিবর্তনের পর UI/layout/interaction-এর ফলাফল পর্যবেক্ষণ করুন।

📌 C. Parent-child / lifecycle practice
   - একই widget-কে `Padding`, `Center`, `SizedBox` বা উপযুক্ত parent-এর মধ্যে রেখে আচরণ তুলনা করুন।
   - Controller বা callback থাকলে lifecycle এবং rebuild পর্যবেক্ষণ করুন।

📌 D. Edge cases
   - ছোট ও বড় screen, empty content, দীর্ঘ content এবং nested layout-এ পরীক্ষা করুন।
   - Unbounded constraints, overflow এবং accessibility বিবেচনা করুন।

📌 G. Important Related Widgets / APIs:
   - LayoutBuilder, BoxConstraints, BuildContext, LayoutBuilder, StatefulWidget
   - Padding
   - SizedBox
   - Center
   - LayoutBuilder

📌 H. Practice Tasks:
   1. Section 1-এর উদাহরণটি রান করে LayoutBuilder-এর মূল কাজ নিজের ভাষায় লিখুন।
   2. Section 1-এ ব্যবহৃত প্রতিটি named argument আলাদা করে পরিবর্তন করুন।
   3. একই উদাহরণ ছোট ও বড় screen-এ পরীক্ষা করুন।
   4. উপযুক্ত parent widget দিয়ে nesting পরিবর্তন করে ফলাফল তুলনা করুন।
   5. Empty, long এবং boundary-case input দিয়ে পরীক্ষা করুন।
   6. প্রযোজ্য হলে state, callback বা controller lifecycle যাচাই করুন।
   7. বাস্তব application-এর একটি ছোট use case তৈরি করুন এবং accessibility/performance পরীক্ষা করুন।

================================================================================
*/
