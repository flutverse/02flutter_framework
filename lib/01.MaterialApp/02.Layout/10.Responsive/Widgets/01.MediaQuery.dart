// File: 01.MediaQuery.dart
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
            title: const Text('01.MediaQuery Practice'),
            backgroundColor: Colors.deepPurple,
            foregroundColor: Colors.white,
          ),
          body: Center(
            child: Builder(
              builder: (context) {
                final size = MediaQuery.sizeOf(context);
                return Text(
                  "${size.width.toStringAsFixed(0)} x ${size.height.toStringAsFixed(0)}",
                );
              },
            ),
          ),
        ),
      );
}

/*
================================================================================
Section 2: লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: MediaQuery)
================================================================================

📌 উইজেটটির অবস্থান (Widget Hierarchy):
   MaterialApp ➔ Scaffold ➔ Center ➔ Builder ➔ [ 🎯 MediaQuery ]

📌 MediaQuery-এর মূল কাজ ও ভূমিকা (Purpose & Role):

1. উদ্দেশ্য (Purpose):
   - Screen size ও accessibility metrics পড়া।
   - MediaQueryData companion class ব্যবহার করে device info পাওয়া যায়।

2. প্যারামিটার ম্যাপিং (Parameter Mapping):
   - MediaQuery.sizeOf(context) → Size (width, height)
   - MediaQuery.of(context) → MediaQueryData (সম্পূর্ণ metrics)

3. প্রধান বৈশিষ্ট্য (Key Features):
   - Responsive layout তৈরিতে মূল হাতিয়ার।
   - padding, viewInsets, devicePixelRatio পড়া যায়।

4. Child Relationship:
   - MediaQuery একটি InheritedWidget — context দিয়ে access করা হয়।

5. State Management:
   - নিজে state রাখে না; context rebuild হয় metrics বদলালে।

6. গুরুত্বপূর্ণ বিষয় (Important):
   - ⚠️ MediaQuery.of(context) পুরো MediaQueryData rebuild trigger করে — sizeOf/paddingOf ব্যবহার করুন।

📌 শেখার লক্ষ্য (Learning Objectives):
   - MediaQuery.sizeOf বুঝতে পারা।
   - MediaQueryData companion জানা।
================================================================================
*/

/*
================================================================================
Section 3: MediaQuery – ALL PROPERTIES WITH DEFAULT VALUES
================================================================================

MediaQuery একটি InheritedWidget — constructor এ direct property নেই;
context দিয়ে access করা হয়:

  MediaQuery.of(context)        // MediaQueryData (সম্পূর্ণ)
  MediaQuery.sizeOf(context)    // Size
  MediaQuery.paddingOf(context) // EdgeInsets
  MediaQuery.viewInsetsOf(context) // EdgeInsets (keyboard)

📋 ব্যবহার (Usage):
  final size = MediaQuery.sizeOf(context);
  Text("${size.width} x ${size.height}");

Default: runtime-determined (device metrics)।
================================================================================
*/

/*
================================================================================
Section 4: MediaQueryData (companion) – ALL MAIN PROPERTIES WITH DEFAULT VALUES
================================================================================

class MediaQueryData {
  Size size;                       // screen size
  EdgeInsets padding;              // safe area padding
  EdgeInsets viewInsets;           // keyboard insets
  EdgeInsets viewPadding;          // view padding
  double devicePixelRatio;         // pixel density
  double textScaleFactor;          // text scale
  Orientation orientation;         // portrait/landscape
  bool boldText;                   // accessibility bold
  bool disableAnimations;          // reduce motion
  bool invertColors;               // invert colors
  bool highContrast;               // high contrast
  Brightness platformBrightness;   // light/dark
}

📋 ব্যবহার (Usage):
  final mq = MediaQuery.of(context);
  mq.size.width
  mq.padding.top
  mq.viewInsets.bottom  // keyboard height

⚠️ sizeOf/paddingOf ব্যবহার করলে শুধু সেই property rebuild trigger হয়।
================================================================================
*/

/*
================================================================================
Section 5: EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================

A. Responsive text:
   Text("Hello", style: TextStyle(fontSize: MediaQuery.textScaleFactorOf(context) * 16))

B. Keyboard-aware padding:
   Padding(padding: MediaQuery.viewInsetsOf(context), child: TextField())

📌 Related:
   - MediaQuery, MediaQueryData, Size, Orientation

📌 Practice Tasks:
   1. Screen size দেখান।
   2. Keyboard open হলে UI shift করুন।
   3. SafeArea vs MediaQuery.padding তুলনা করুন।
================================================================================
*/

/*
================================================================================
🇧🇩 2. লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Topic: MediaQuery)
================================================================================

📌 উইজেটটির অবস্থান (Widget Hierarchy):
   MaterialApp ➔ Scaffold ➔ ... ➔ [ 🎯 MediaQuery ]

📌 MediaQuery-এর মূল কাজ ও ভূমিকা (Purpose & Role):

1. উদ্দেশ্য (Purpose):
   - MediaQuery কী সমস্যা সমাধান করে এবং Flutter UI-তে কোথায় ব্যবহার হয় তা বোঝা।
   - প্রয়োজনীয় parent/child constraints, layout বা interaction-এর সঙ্গে এর সম্পর্ক বোঝা।
   - সাধারণ ব্যবহার, গুরুত্বপূর্ণ configuration এবং edge case শনাক্ত করা।

2. প্যারামিটার / কনফিগারেশন ম্যাপিং (Parameter Mapping):
   - `File`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `package`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `backgroundColor`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `foregroundColor`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `builder`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `Widget`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `Relationship`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `Management`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `Default`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `text`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `style`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `fontSize`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।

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
   - MediaQuery-এর উদ্দেশ্য ও সঠিক ব্যবহারের ক্ষেত্র ব্যাখ্যা করতে পারা।
   - Section 1-এর runnable example থেকে গুরুত্বপূর্ণ configuration শনাক্ত করা।
   - Parent constraints, state এবং lifecycle-এর প্রভাব বুঝতে পারা।
   - বাস্তব responsive application-এ উপযুক্তভাবে ব্যবহার করতে পারা。

================================================================================
🇧🇩 3. MEDIAQUERY – API / CONFIGURATION REFERENCE
================================================================================

MediaQuery:
  // 1. File: এই ফাইলে ব্যবহৃত named argument
  // 2. package: এই ফাইলে ব্যবহৃত named argument
  // 3. backgroundColor: এই ফাইলে ব্যবহৃত named argument
  // 4. foregroundColor: এই ফাইলে ব্যবহৃত named argument
  // 5. builder: এই ফাইলে ব্যবহৃত named argument
  // 6. Widget: এই ফাইলে ব্যবহৃত named argument
  // 7. Relationship: এই ফাইলে ব্যবহৃত named argument
  // 8. Management: এই ফাইলে ব্যবহৃত named argument
  // 9. Default: এই ফাইলে ব্যবহৃত named argument
  // 10. text: এই ফাইলে ব্যবহৃত named argument
  // 11. style: এই ফাইলে ব্যবহৃত named argument
  // 12. fontSize: এই ফাইলে ব্যবহৃত named argument
  // 13. padding: এই ফাইলে ব্যবহৃত named argument
  // 14. Related: এই ফাইলে ব্যবহৃত named argument

  // নোট:
  // উপরের তালিকাটি এই ফাইলে শনাক্ত হওয়া configuration-কে নির্দেশ করে।
  // এটি Flutter SDK-এর সম্পূর্ণ constructor signature দাবি করে না।
  // Required positional arguments, inherited members এবং version-specific
  // parameters জানতে সংশ্লিষ্ট Flutter API documentation দেখুন।

================================================================================
🇧🇩 4. RELATED CONFIGURATION CLASS – MEDIAQUERYDATA
================================================================================

MediaQueryData:
  // এই ফাইলে শনাক্ত companion/configuration type: MediaQueryData
  // এর property set সংশ্লিষ্ট SDK class-এর উপর নির্ভরশীল।
  // সাধারণত style, behavior, controller, delegate বা theme class
  // মূল widget/topic-এর আচরণ কনফিগার করে।
  // Section 1-এ companion object থাকলে সেটির property-গুলো পরিবর্তন করে পরীক্ষা করুন。

================================================================================
🇧🇩 5. EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================

📌 A. Basic use
   - `MediaQuery`-এর মূল ব্যবহার এই ফাইলের Section 1-এর runnable example-এ দেখানো হয়েছে।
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
   - MediaQuery, MediaQueryData, BuildContext, LayoutBuilder, StatefulWidget
   - Padding
   - SizedBox
   - Center
   - LayoutBuilder

📌 H. Practice Tasks:
   1. Section 1-এর উদাহরণটি রান করে MediaQuery-এর মূল কাজ নিজের ভাষায় লিখুন।
   2. Section 1-এ ব্যবহৃত প্রতিটি named argument আলাদা করে পরিবর্তন করুন।
   3. একই উদাহরণ ছোট ও বড় screen-এ পরীক্ষা করুন।
   4. উপযুক্ত parent widget দিয়ে nesting পরিবর্তন করে ফলাফল তুলনা করুন।
   5. Empty, long এবং boundary-case input দিয়ে পরীক্ষা করুন।
   6. প্রযোজ্য হলে state, callback বা controller lifecycle যাচাই করুন।
   7. বাস্তব application-এর একটি ছোট use case তৈরি করুন এবং accessibility/performance পরীক্ষা করুন।

================================================================================
*/
